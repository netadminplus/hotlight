--[[
  HotLight Authentication Library
  Validates credentials against UCI user database.
  Called from shell CGI (hotlight.sh) via: lua /etc/hotlight/lib/auth.lua <username> <password> <clientid>
  Exit codes: 0=success, 1=invalid credentials, 2=account disabled, 3=hotspot full, 4=input error
  Stdout: on success prints "OK [session_timeout] [rate_limit_rx] [rate_limit_tx]"
          on failure prints error code string
]]

-- Use the standard OpenWrt UCI Lua binding (libuci-lua package)
local ok, uci_lib = pcall(require, "uci")
if not ok then
    io.write("uci_unavailable\n")
    os.exit(4)
end
local cursor = uci_lib.cursor()

local username = arg[1] or ""
local password = arg[2] or ""
local clientid = arg[3] or ""

-- Validate inputs
if username == "" then
    io.write("username_required\n"); os.exit(4)
end
if password == "" then
    io.write("password_required\n"); os.exit(4)
end

-- Count active authenticated clients via ndsctl
local function count_active_sessions()
    local f = io.popen("ndsctl json 2>/dev/null")
    if not f then return 0 end
    local data = f:read("*a")
    f:close()
    -- Extract clients_auth count from JSON
    local n = tonumber(data:match('"clients_auth"%s*:%s*(%d+)')) or 0
    return n
end

-- Get configured client limit
local max_clients = tonumber(cursor:get("hotlight", "hotspot", "max_clients")) or 5

-- Free-tier limit check (max_clients=0 means unlimited / paid)
if max_clients > 0 then
    local active = count_active_sessions()
    if active >= max_clients then
        io.write("hotspot_full\n"); os.exit(3)
    end
end

-- Find user in UCI config
local found_user = nil
cursor:foreach("hotlight", "user", function(s)
    if s.username == username then
        found_user = s
        return false -- stop iteration
    end
end)

if not found_user then
    io.write("invalid_credentials\n"); os.exit(1)
end

if found_user.enabled == "0" then
    io.write("account_disabled\n"); os.exit(2)
end

-- Password check (plain text in C1 — hashed in C2)
if found_user.password ~= password then
    io.write("invalid_credentials\n"); os.exit(1)
end

-- Load user profile
local profile_name = found_user.profile or "default"
local profile = nil
cursor:foreach("hotlight", "profile", function(s)
    if s[".name"] == profile_name then
        profile = s
        return false
    end
end)

-- Use defaults if profile not found
local session_timeout = tonumber((profile and profile.session_timeout) or
    cursor:get("hotlight", "hotspot", "session_timeout") or "0")
local rate_rx  = tonumber((profile and profile.rate_limit_rx)  or "0")
local rate_tx  = tonumber((profile and profile.rate_limit_tx)  or "0")

-- Authorize client via ndsctl
-- ndsctl auth <clientid> <timeout_seconds> <username>
local auth_cmd = string.format(
    "ndsctl auth '%s' '%d' '%s' 2>/dev/null",
    clientid:gsub("'", ""), session_timeout, username:gsub("'", "")
)
local ret = os.execute(auth_cmd)

if ret ~= 0 then
    -- ndsctl auth failed (client may have already authenticated or disconnected)
    -- Log but don't fail — the client might still be valid
    os.execute("logger -t hotlight 'ndsctl auth returned non-zero for " .. username .. "'")
end

-- Log successful auth
os.execute(string.format(
    "logger -t hotlight 'LOGIN_OK user=%s timeout=%d rate_rx=%d rate_tx=%d'",
    username, session_timeout, rate_rx, rate_tx
))

-- Output result for the shell CGI to read
io.write(string.format("OK %d %d %d\n", session_timeout, rate_rx, rate_tx))
os.exit(0)
