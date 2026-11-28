PREFIX ?= /usr
FORTUNEDIR ?= $(PREFIX)/share/games/fortunes
USER_FORTUNEDIR ?= $(HOME)/.local/share/games/fortunes
STRFILE ?= strfile

all: cassandra.dat

cassandra.dat: cassandra
	$(STRFILE) cassandra cassandra.dat

install: cassandra cassandra.dat
	install -d $(DESTDIR)$(FORTUNEDIR)
	install -m 0644 cassandra $(DESTDIR)$(FORTUNEDIR)/cassandra
	install -m 0644 cassandra.dat $(DESTDIR)$(FORTUNEDIR)/cassandra.dat

install-user: cassandra cassandra.dat
	install -d $(USER_FORTUNEDIR)
	install -m 0644 cassandra $(USER_FORTUNEDIR)/cassandra
	install -m 0644 cassandra.dat $(USER_FORTUNEDIR)/cassandra.dat

uninstall:
	rm -f $(DESTDIR)$(FORTUNEDIR)/cassandra $(DESTDIR)$(FORTUNEDIR)/cassandra.dat

clean:
	rm -f cassandra.dat

.PHONY: all install install-user uninstall clean
