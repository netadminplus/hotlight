local m, s, o

m = Map("hotlight", translate("Users"),
    translate("Manage local hotspot users."))

s = m:section(TypedSection, "user", translate("Users"))
s.addremove = true
s.anonymous = true
s.template = "cbi/tblsection"

o = s:option(Value, "username", translate("Username"))
o.datatype = "string"
o.rmempty = false

o = s:option(Value, "password", translate("Password"))
o.password = true
o.datatype = "string"
o.rmempty = false

o = s:option(Value, "profile", translate("Profile"))
o.default = "default"

local uci = require "luci.model.uci"
local cursor = uci.cursor()
cursor:foreach("hotlight", "profile", function(s)
    o:value(s[".name"], s.name or s[".name"])
end)

o = s:option(Flag, "enabled", translate("Enabled"))
o.default = "1"

return m
