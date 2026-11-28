#!/bin/sh
#
# HotLight FAS (Forward Authentication Service) CGI Handler
# Served by uhttpd in CGI mode on port 2050
#
# openNDS redirects unauthenticated clients to:
#   http://[gateway-ip]:2050/cgi-bin/hotlight.sh?clientid=X&gatewayname=Y&...
#
# GET  → show login form
# POST → validate credentials → call ndsctl to authorize → show result

# Read splash config from UCI
get_config() {
    uci -q get "hotlight.$1.$2" 2>/dev/null || echo "$3"
}

TITLE=$(get_config page title "Welcome")
WELCOME=$(get_config page welcome_msg "Sign in to access the internet")
FOOTER=$(get_config page footer_text "Powered by HotLight")
BG_COLOR=$(get_config page bg_color "#f8fafc")
BTN_COLOR=$(get_config page btn_color "#2563eb")
LOGO=$(get_config page logo "")

# URL-decode a string
url_decode() {
    printf '%b' "$(echo "$1" | sed 's/+/ /g; s/%\([0-9A-Fa-f][0-9A-Fa-f]\)/\\x\1/g')"
}

# Parse a specific field from query string or POST body
parse_field() {
    local body="$1"
    local field="$2"
    echo "$body" | grep -oE "${field}=[^&]*" | head -1 | cut -d= -f2- | \
        sed 's/+/ /g; s/%\([0-9A-Fa-f][0-9A-Fa-f]\)/\\x\1/g' | xargs printf '%b'
}

# HTML-escape a string
html_escape() {
    echo "$1" | sed 's/&/\&amp;/g; s/</\&lt;/g; s/>/\&gt;/g; s/"/\&quot;/g'
}

render_page() {
    local error_html="$1"
    local clientid="$2"

    local title_e=$(html_escape "$TITLE")
    local welcome_e=$(html_escape "$WELCOME")
    local footer_e=$(html_escape "$FOOTER")
    local clientid_e=$(html_escape "$clientid")
    local logo_html=""

    [ -n "$LOGO" ] && logo_html="<div class=\"logo\"><img src=\"$(html_escape "$LOGO")\" alt=\"logo\"></div>"

    cat << HTML
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>${title_e}</title>
<style>
*{box-sizing:border-box;margin:0;padding:0}
body{font-family:-apple-system,BlinkMacSystemFont,'Segoe UI',sans-serif;
     background:${BG_COLOR};min-height:100vh;display:flex;align-items:center;
     justify-content:center;padding:1rem}
.card{background:#fff;border-radius:16px;box-shadow:0 4px 24px rgba(0,0,0,.08);
      padding:2.5rem;width:100%;max-width:400px}
.logo{text-align:center;margin-bottom:1.5rem}
.logo img{max-height:60px;max-width:200px}
h1{text-align:center;font-size:1.4rem;font-weight:700;color:#1e293b;margin-bottom:.4rem}
.sub{text-align:center;color:#64748b;font-size:.9rem;margin-bottom:1.8rem}
label{display:block;font-size:.85rem;font-weight:600;color:#374151;margin-bottom:.4rem}
input{width:100%;padding:.75rem 1rem;border:1.5px solid #e2e8f0;border-radius:10px;
      font-size:1rem;outline:none;margin-bottom:1rem}
input:focus{border-color:${BTN_COLOR}}
.btn{width:100%;padding:.85rem;background:${BTN_COLOR};color:#fff;border:none;
     border-radius:10px;font-size:1rem;font-weight:600;cursor:pointer}
.err{background:#fef2f2;border:1px solid #fecaca;color:#dc2626;padding:.75rem 1rem;
     border-radius:8px;font-size:.88rem;margin-bottom:1rem}
.foot{text-align:center;color:#94a3b8;font-size:.78rem;margin-top:1.5rem}
</style>
</head>
<body>
<div class="card">
  ${logo_html}
  <h1>${title_e}</h1>
  <p class="sub">${welcome_e}</p>
  ${error_html}
  <form method="POST" action="/cgi-bin/hotlight.sh">
    <input type="hidden" name="clientid" value="${clientid_e}">
    <label>Username</label>
    <input type="text" name="username" autocomplete="username" autocapitalize="off" required>
    <label>Password</label>
    <input type="password" name="password" autocomplete="current-password" required>
    <button type="submit" class="btn">Sign In</button>
  </form>
  <p class="foot">${footer_e}</p>
</div>
</body>
</html>
HTML
}

render_success() {
    local username="$1"
    local username_e=$(html_escape "$username")
    local footer_e=$(html_escape "$FOOTER")
    cat << HTML
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Connected</title>
<style>
*{box-sizing:border-box;margin:0;padding:0}
body{font-family:-apple-system,BlinkMacSystemFont,'Segoe UI',sans-serif;
     background:${BG_COLOR};min-height:100vh;display:flex;align-items:center;
     justify-content:center;padding:1rem}
.card{background:#fff;border-radius:16px;box-shadow:0 4px 24px rgba(0,0,0,.08);
      padding:2.5rem;width:100%;max-width:400px;text-align:center}
.icon{font-size:3rem;margin-bottom:1rem;color:#16a34a}
h1{font-size:1.4rem;font-weight:700;color:#1e293b;margin-bottom:.5rem}
p{color:#64748b;font-size:.9rem;margin-bottom:1.5rem}
.btn{display:inline-block;padding:.75rem 2rem;background:${BTN_COLOR};color:#fff;
     border-radius:10px;font-size:.95rem;font-weight:600;text-decoration:none}
.foot{color:#94a3b8;font-size:.78rem;margin-top:1.5rem}
</style>
</head>
<body>
<div class="card">
  <div class="icon">✓</div>
  <h1>You're connected!</h1>
  <p>Welcome, <strong>${username_e}</strong>. You have internet access.</p>
  <a href="http://detectportal.firefox.com/" class="btn">Continue</a>
  <p class="foot">${footer_e}</p>
</div>
</body>
</html>
HTML
}

# Error messages
error_message() {
    local code="$1"
    case "$code" in
        invalid_credentials) echo "Incorrect username or password." ;;
        username_required)   echo "Please enter your username." ;;
        password_required)   echo "Please enter your password." ;;
        account_disabled)    echo "This account is disabled. Contact the administrator." ;;
        hotspot_full)        echo "The hotspot is full. Please try again later." ;;
        uci_unavailable)     echo "Server error. Please contact the administrator." ;;
        *)                   echo "Login failed. Please try again." ;;
    esac
}

# Main CGI handler
printf "Content-Type: text/html; charset=utf-8\r\n"

METHOD="${REQUEST_METHOD:-GET}"
QUERY="${QUERY_STRING:-}"

if [ "$METHOD" = "GET" ]; then
    # GET — show login form
    CLIENTID=$(parse_field "$QUERY" "clientid")
    printf "\r\n"
    render_page "" "$CLIENTID"

elif [ "$METHOD" = "POST" ]; then
    # POST — read body and authenticate
    CONTENT_LENGTH="${CONTENT_LENGTH:-0}"
    BODY=""
    if [ "$CONTENT_LENGTH" -gt 0 ]; then
        BODY=$(dd bs=1 count="$CONTENT_LENGTH" 2>/dev/null)
    fi

    USERNAME=$(parse_field "$BODY" "username")
    PASSWORD=$(parse_field "$BODY" "password")
    CLIENTID=$(parse_field "$BODY" "clientid")

    if [ -z "$USERNAME" ] || [ -z "$PASSWORD" ]; then
        printf "\r\n"
        ERR=$(error_message "invalid_credentials")
        render_page "<div class=\"err\">$ERR</div>" "$CLIENTID"
    else
        # Call Lua auth validator
        AUTH_RESULT=$(lua /etc/hotlight/lib/auth.lua "$USERNAME" "$PASSWORD" "$CLIENTID" 2>/dev/null)
        AUTH_EXIT=$?

        if [ $AUTH_EXIT -eq 0 ]; then
            printf "\r\n"
            render_success "$USERNAME"
        else
            printf "\r\n"
            ERR=$(error_message "$AUTH_RESULT")
            render_page "<div class=\"err\">$ERR</div>" "$CLIENTID"
        fi
    fi

else
    printf "Status: 405 Method Not Allowed\r\n\r\n"
    echo "<h1>405 Method Not Allowed</h1>"
fi
