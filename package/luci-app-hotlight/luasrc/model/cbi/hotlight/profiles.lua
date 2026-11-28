local m, s, o

m = Map("hotlight", translate("Profiles"),
    translate("Profiles define bandwidth limits and session settings applied to users."))

s = m:section(TypedSection, "profile", translate("Profiles"))
s.addremove = true
s.anonymous = false
s.template = "cbi/tblsection"

o = s:option(Value, "name", translate("Name"))
o.datatype = "string"
o.rmempty = false

o = s:option(Value, "rate_limit_rx", translate("Download Limit (kbps)"))
o.datatype = "uinteger"
o.placeholder = "0"
o.description = translate("0 = unlimited")

o = s:option(Value, "rate_limit_tx", translate("Upload Limit (kbps)"))
o.datatype = "uinteger"
o.placeholder = "0"
o.description = translate("0 = unlimited")

o = s:option(Value, "session_timeout", translate("Session Timeout (sec)"))
o.datatype = "uinteger"
o.placeholder = "0"

o = s:option(Value, "idle_timeout", translate("Idle Timeout (sec)"))
o.datatype = "uinteger"
o.placeholder = "0"

o = s:option(Value, "shared_users", translate("Max Concurrent Logins"))
o.datatype = "uinteger"
o.placeholder = "1"

return m
