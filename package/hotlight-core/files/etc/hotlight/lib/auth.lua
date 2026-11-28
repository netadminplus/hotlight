--[[
  HotLight Authentication Library
  Validates credentials against UCI user database
  Called by FAS (Forward Authentication Service) handler
]]

local uci = require "luci.model.uci".cursor()

local M = {}

-- Hash password with SHA256 (simple implementation using openssl)
local function hash_password(password)
    local handle = io.popen("echo -n '" .. password:gsub("'", "'\\''") .. "' | openssl dgst -sha256 | awk '{print $2}'")
    local result = handle:read("*a"):gsub("%s+", "")
    handle:close()
    return result
end

-- Count currently active sessions
local function count_active_sessions()
    local count = 0
    local f = io.popen("ndsctl json 2>/dev/null | jsonfilter -e '@.clients_auth' 2>/dev/null || echo 0")
    if f then
        local n = tonumber(f:read("*a"):gsub("%s+", "")) or 0
        f:close()
        count = n
    end
    return count
end

-- Get max_clients from config
local function get_max_clients()
    local max = tonumber(uci:get("hotlight", "hotspot", "max_clients")) or 5
    return max
end

-- Look up a user in UCI config
local function find_user(username)
    local user = nil
    uci:foreach("hotlight", "user", function(s)
        if s.username == username then
            user = s
            return false -- stop iteration
        end
    end)
    return user
end

-- Get user profile
local function get_profile(profile_name)
    local profile = nil
    local name = profile_name or "default"
    uci:foreach("hotlight", "profile", function(s)
        if s[".name"] == name or s.name == name then
            profile = s
            return false
        end
    end)
    -- Fallback to default profile values
    if not profile then
        profile = {
            rate_limit_rx = "0",
            rate_limit_tx = "0",
            session_timeout = "0",
            idle_timeout = "0",
            shared_users = "1"
        }
    end
    return profile
end

--[[
  Authenticate a user by username and password.
  Returns:
    true, profile  -- on success
    false, reason  -- on failure
]]
function M.authenticate(username, password)
    if not username or username == "" then
        return false, "username_required"
    end
    if not password or password == "" then
        return false, "password_required"
    end

    -- Check client limit (free tier enforcement)
    local max = get_max_clients()
    if max > 0 then
        local active = count_active_sessions()
        if active >= max then
            return false, "hotspot_full"
        end
    end

    -- Find user
    local user = find_user(username)
    if not user then
        return false, "invalid_credentials"
    end

    -- Check enabled
    if user.enabled == "0" then
        return false, "account_disabled"
    end

    -- Validate password (plain text in C1 — hashed storage added in C2)
    if user.password ~= password then
        return false, "invalid_credentials"
    end

    local profile = get_profile(user.profile)
    return true, profile
end

--[[
  Authorize a client MAC address with openNDS after successful auth.
  clientid is the token from openNDS FAS.
]]
function M.authorize_client(clientid, username, profile)
    local timeout = tonumber(profile.session_timeout) or 0
    local cmd

    if timeout > 0 then
        cmd = string.format("ndsctl auth %s %d %s 2>/dev/null",
            clientid, timeout, username)
    else
        cmd = string.format("ndsctl auth %s 0 %s 2>/dev/null",
            clientid, username)
    end

    local ret = os.execute(cmd)
    return ret == 0
end

--[[
  Log an authentication event
]]
function M.log_event(event, username, mac, reason)
    local msg = string.format(
        "[hotlight] %s user=%s mac=%s reason=%s",
        event, username or "-", mac or "-", reason or "-"
    )
    os.execute("logger -t hotlight '" .. msg:gsub("'", "") .. "'")
end

return M
