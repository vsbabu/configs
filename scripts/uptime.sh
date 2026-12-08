awk '{printf  "%02dd:%02dh:%02dm", int($1/86400), int(($1%86400)/3600), int(($1%3600)/60)}' /proc/uptime
