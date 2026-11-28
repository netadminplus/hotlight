module("luci.controller.hotlight", package.seeall)

function index()
    local e = entry({"admin", "services", "hotlight"}, firstchild(), "HotLight", 60)
    e.dependent = false
    e.acl_depends = { "luci-app-hotlight" }

    entry({"admin", "services", "hotlight", "status"},
        template("hotlight/status"), "Status", 1)

    entry({"admin", "services", "hotlight", "users"},
        arcombine(cbi("hotlight/users"), cbi("hotlight/user_edit")), "Users", 2)

    entry({"admin", "services", "hotlight", "profiles"},
        cbi("hotlight/profiles"), "Profiles", 3)

    entry({"admin", "services", "hotlight", "settings"},
        cbi("hotlight/settings"), "Settings", 10)
end
