local conf_file = "/etc/p1ctrl.conf"
thepid1.log("Runlevel 2: Reading service table from " .. conf_file .. "...")
local count = thepid1.parse_and_run_conf(conf_file)

if count == 0 then
    thepid1.log("Warning: No entries in " .. conf_file .. ". Fallback to Runlevel 1.")
    thepid1.switch_runlevel(1)
end
