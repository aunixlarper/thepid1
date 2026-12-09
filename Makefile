PREFIX ?= /usr
DESTDIR ?=

install:
	install -d $(DESTDIR)/etc/thepid1/runlevels
	install -d $(DESTDIR)$(PREFIX)/bin

	install -m 755 thepid1/pid1.lua $(DESTDIR)/etc/thepid1/pid1.lua
	install -m 644 thepid1/runlevels/*.lua $(DESTDIR)/etc/thepid1/runlevels/
	install -m 755 pid1 $(DESTDIR)$(PREFIX)/bin/pid1

	printf "# /etc/p1ctrl.conf - thepid1 service table\n# Format: <binary> [args...]       <exec|daemon>\n# It is not recommended to edit this file directly, instead, please use pid1 --add.\n" > $(DESTDIR)/etc/p1ctrl.conf
	chmod 644 $(DESTDIR)/etc/p1ctrl.conf

	ln -sf /etc/thepid1/pid1.lua $(DESTDIR)$(PREFIX)/bin/thepid1

install-sysvcompat:
	install -d $(DESTDIR)/etc/thepid1
	install -d $(DESTDIR)$(PREFIX)/bin
	install -m 755 thepid1/sysv-power $(DESTDIR)/etc/thepid1/sysv-power
	ln -sf /etc/thepid1/sysv-power $(DESTDIR)$(PREFIX)/bin/poweroff
	ln -sf /etc/thepid1/sysv-power $(DESTDIR)$(PREFIX)/bin/halt
	ln -sf /etc/thepid1/sysv-power $(DESTDIR)$(PREFIX)/bin/reboot
	ln -sf /etc/thepid1/pid1.lua $(DESTDIR)$(PREFIX)/bin/init

