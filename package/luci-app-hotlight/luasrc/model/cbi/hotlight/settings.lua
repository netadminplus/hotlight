local m, s, o

m = Map("hotlight", translate("HotLight Settings"),
    translate("Configure your HotLight hotspot."))

-- Main hotspot settings
s = m:section(NamedSection, "hotspot", "hotlight", translate("Hotspot"))
s.addremove = false

o = s:option(Flag, "enabled", translate("Enable Hotspot"))
o.default = "1"

o = s:option(Value, "interface", translate("Interface"))
o.datatype = "string"
o.default = "br-lan"
o.placeholder = "br-lan"

o = s:option(Value, "gateway_name", translate("Hotspot Name"))
o.datatype = "string"
o.placeholder = "HotLight Hotspot"

o = s:option(Value, "max_clients", translate("Max Concurrent Clients"))
o.datatype = "uinteger"
o.placeholder = "5"
o:value("5", "5 (Free Tier)")
o:value("0", "Unlimited (License Required)")
o.description = translate("Free tier is limited to 5 concurrent clients.")

o = s:option(Value, "session_timeout", translate("Session Timeout (seconds)"))
o.datatype = "uinteger"
o.placeholder = "0"
o.description = translate("0 = no timeout")

o = s:option(Value, "idle_timeout", translate("Idle Timeout (seconds)"))
o.datatype = "uinteger"
o.placeholder = "0"
o.description = translate("0 = disabled")

-- Splash page settings
s = m:section(NamedSection, "page", "splash", translate("Splash Page"))
s.addremove = false

o = s:option(Value, "title", translate("Page Title"))
o.placeholder = "Welcome"

o = s:option(Value, "welcome_msg", translate("Welcome Message"))
o.placeholder = "Sign in to access the internet"

o = s:option(Value, "footer_text", translate("Footer Text"))
o.placeholder = "Powered by HotLight"

o = s:option(Value, "bg_color", translate("Background Color"))
o.placeholder = "#f8fafc"

o = s:option(Value, "btn_color", translate("Button Color"))
o.placeholder = "#2563eb"

-- License section
s = m:section(NamedSection, "license", "hotlight_license", translate("License"))
s.addremove = false

o = s:option(Value, "key", translate("License Key"))
o.placeholder = "Enter your license key"
o.password = false
o.description = translate("Purchase a license at hotlight.io to unlock unlimited clients and premium features.")

return m
