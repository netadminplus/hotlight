--[[
  HotLight FAS (Forward Authentication Service)
  Handles all HTTP requests from openNDS captive portal engine.

  Flow:
    GET  /         → show splash/login page
    POST /login    → process login form
    GET  /logout   → log out the client
    GET  /status   → session status page
]]

local auth = require "/etc/hotlight/lib/auth"
local uci  = require("luci.model.uci").cursor()

-- Read splash page config
local function get_splash_config()
    return {
        title       = uci:get("hotlight", "page", "title")       or "Welcome",
        welcome_msg = uci:get("hotlight", "page", "welcome_msg") or "Sign in to access the internet",
        footer      = uci:get("hotlight", "page", "footer_text") or "Powered by HotLight",
        logo        = uci:get("hotlight", "page", "logo")        or "",
        bg_color    = uci:get("hotlight", "page", "bg_color")    or "#f8fafc",
        btn_color   = uci:get("hotlight", "page", "btn_color")   or "#2563eb",
    }
end

-- Parse URL-encoded form data
local function parse_post(body)
    local params = {}
    for k, v in body:gmatch("([^&=]+)=([^&]*)") do
        local function url_decode(s)
            return (s:gsub("%%(%x%x)", function(h) return string.char(tonumber(h, 16)) end):gsub("+", " "))
        end
        params[url_decode(k)] = url_decode(v)
    end
    return params
end

-- Parse query string from URL
local function parse_query(qs)
    return parse_post(qs or "")
end

-- HTML escape
local function html_escape(s)
    if not s then return "" end
    return s:gsub("&","&amp;"):gsub("<","&lt;"):gsub(">","&gt;"):gsub('"',"&quot;")
end

-- Render the login page
local function render_login(cfg, error_msg, clientid, gatewayname)
    local err_html = ""
    if error_msg then
        local messages = {
            invalid_credentials = "Incorrect username or password.",
            username_required   = "Please enter your username.",
            password_required   = "Please enter your password.",
            account_disabled    = "This account is disabled.",
            hotspot_full        = "The hotspot is full. Please try again later.",
        }
        local msg = messages[error_msg] or "Login failed. Please try again."
        err_html = string.format(
            '<div class="error">%s</div>',
            html_escape(msg)
        )
    end

    return string.format([[<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>%s</title>
<style>
  *{box-sizing:border-box;margin:0;padding:0}
  body{font-family:-apple-system,BlinkMacSystemFont,'Segoe UI',sans-serif;
       background:%s;min-height:100vh;display:flex;align-items:center;justify-content:center;padding:1rem}
  .card{background:#fff;border-radius:16px;box-shadow:0 4px 24px rgba(0,0,0,.08);
        padding:2.5rem;width:100%%;max-width:400px}
  .logo{text-align:center;margin-bottom:1.5rem}
  .logo img{max-height:60px;max-width:200px}
  h1{text-align:center;font-size:1.4rem;font-weight:700;color:#1e293b;margin-bottom:.4rem}
  .subtitle{text-align:center;color:#64748b;font-size:.9rem;margin-bottom:1.8rem}
  label{display:block;font-size:.85rem;font-weight:600;color:#374151;margin-bottom:.4rem}
  input{width:100%%;padding:.75rem 1rem;border:1.5px solid #e2e8f0;border-radius:10px;
        font-size:1rem;outline:none;transition:border-color .2s;margin-bottom:1rem}
  input:focus{border-color:%s}
  .btn{width:100%%;padding:.85rem;background:%s;color:#fff;border:none;border-radius:10px;
       font-size:1rem;font-weight:600;cursor:pointer;transition:opacity .2s}
  .btn:hover{opacity:.88}
  .error{background:#fef2f2;border:1px solid #fecaca;color:#dc2626;padding:.75rem 1rem;
         border-radius:8px;font-size:.88rem;margin-bottom:1rem}
  .footer{text-align:center;color:#94a3b8;font-size:.78rem;margin-top:1.5rem}
</style>
</head>
<body>
<div class="card">
  %s
  <h1>%s</h1>
  <p class="subtitle">%s</p>
  %s
  <form method="POST" action="/login">
    <input type="hidden" name="clientid" value="%s">
    <label>Username</label>
    <input type="text" name="username" autocomplete="username" autocapitalize="off" required>
    <label>Password</label>
    <input type="password" name="password" autocomplete="current-password" required>
    <button type="submit" class="btn">Sign In</button>
  </form>
  <p class="footer">%s</p>
</div>
</body>
</html>]],
        html_escape(cfg.title),
        html_escape(cfg.bg_color),
        html_escape(cfg.btn_color),
        html_escape(cfg.btn_color),
        cfg.logo ~= "" and string.format('<div class="logo"><img src="%s" alt="logo"></div>', html_escape(cfg.logo)) or "",
        html_escape(cfg.title),
        html_escape(cfg.welcome_msg),
        err_html,
        html_escape(clientid or ""),
        html_escape(cfg.footer)
    )
end

-- Render success page
local function render_success(cfg, username)
    return string.format([[<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Connected</title>
<style>
  *{box-sizing:border-box;margin:0;padding:0}
  body{font-family:-apple-system,BlinkMacSystemFont,'Segoe UI',sans-serif;
       background:%s;min-height:100vh;display:flex;align-items:center;justify-content:center;padding:1rem}
  .card{background:#fff;border-radius:16px;box-shadow:0 4px 24px rgba(0,0,0,.08);
        padding:2.5rem;width:100%%;max-width:400px;text-align:center}
  .icon{font-size:3rem;margin-bottom:1rem}
  h1{font-size:1.4rem;font-weight:700;color:#1e293b;margin-bottom:.5rem}
  p{color:#64748b;font-size:.9rem;margin-bottom:1.5rem}
  .btn{display:inline-block;padding:.75rem 2rem;background:%s;color:#fff;
       border-radius:10px;font-size:.95rem;font-weight:600;text-decoration:none}
  .footer{color:#94a3b8;font-size:.78rem;margin-top:1.5rem}
</style>
</head>
<body>
<div class="card">
  <div class="icon">✓</div>
  <h1>You're connected!</h1>
  <p>Welcome, <strong>%s</strong>. You now have internet access.</p>
  <a href="http://detectportal.firefox.com/" class="btn">Continue</a>
  <p class="footer">%s</p>
</div>
</body>
</html>]],
        html_escape(cfg.bg_color),
        html_escape(cfg.btn_color),
        html_escape(username),
        html_escape(cfg.footer)
    )
end

-- Main FAS handler (called by uhttpd for each request)
local method  = os.getenv("REQUEST_METHOD") or "GET"
local uri     = os.getenv("REQUEST_URI") or "/"
local qs      = os.getenv("QUERY_STRING") or ""
local cfg     = get_splash_config()
local params  = parse_query(qs)

io.write("Content-Type: text/html; charset=utf-8\r\n")

-- GET / or GET /index.html — show login page
if method == "GET" and (uri == "/" or uri:match("^/%?") or uri == "/index.html") then
    local clientid    = params.clientid or params.hid or ""
    local gatewayname = params.gatewayname or ""
    io.write("Status: 200 OK\r\n\r\n")
    io.write(render_login(cfg, nil, clientid, gatewayname))

-- POST /login — process credentials
elseif method == "POST" and uri:match("^/login") then
    local body = io.read("*a") or ""
    local post = parse_post(body)
    local username = post.username or ""
    local password = post.password or ""
    local clientid = post.clientid or ""

    local ok, result = auth.authenticate(username, password)

    if ok then
        local authorized = auth.authorize_client(clientid, username, result)
        auth.log_event("LOGIN_OK", username, nil, nil)
        io.write("Status: 200 OK\r\n\r\n")
        io.write(render_success(cfg, username))
    else
        auth.log_event("LOGIN_FAIL", username, nil, result)
        io.write("Status: 200 OK\r\n\r\n")
        io.write(render_login(cfg, result, clientid, nil))
    end

-- GET /logout
elseif method == "GET" and uri:match("^/logout") then
    local clientid = params.clientid or ""
    if clientid ~= "" then
        os.execute("ndsctl deauth " .. clientid .. " 2>/dev/null")
    end
    io.write("Status: 302 Found\r\n")
    io.write("Location: /\r\n\r\n")

-- GET /status
elseif method == "GET" and uri:match("^/status") then
    io.write("Status: 200 OK\r\n\r\n")
    io.write([[<!DOCTYPE html><html><head><meta charset="UTF-8">
<title>HotLight Status</title></head><body>
<h2>Connected</h2>
<p><a href="/logout">Log out</a></p>
</body></html>]])

else
    io.write("Status: 404 Not Found\r\n\r\n")
    io.write("<h1>404 Not Found</h1>")
end
