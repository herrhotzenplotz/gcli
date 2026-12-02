PAGES!=                 find . -type f -name \*.md | sort -n

LOWDOWN=                lowdown
SBLG=                   sblg
LOWDOWNOPT=             --html-no-escapehtml --html-no-skiphtml
WWWDIR=                 /var/www/herrhotzenplotz.de/gcli/tutorial

.PHONY: all clean installwww
all: index.html

index.html $(PAGES:.md=.html): index.xml template.xml $(PAGES:.md=.xml)
	$(SBLG) -s rcmdline -t template.xml -L $(PAGES:.md=.xml)
	$(SBLG) -s cmdline -t index.xml -o $@ $(PAGES:.md=.xml)

.SUFFIXES: .md .html .xml
.md.xml:
	@echo "<article data-sblg-article=\"1\">" >$@
	@echo " <header>" >>$@
	@echo "  <h2>`$(LOWDOWN) -X title $<`</h2>" >>$@
	@echo " </header>" >>$@
	$(LOWDOWN) $(LOWDOWNOPT) $< >>$@
	@echo "</article>" >>$@

clean:
	rm -f $(PAGES:.md=.html) $(PAGES:.md=.xml) index.html

installwww: all
	mkdir -p $(WWWDIR)
	install -m 0444 -o www -g www index.html $(PAGES:.md=.html) *.css $(WWWDIR)
