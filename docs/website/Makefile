#
# (BSD)-Makefile for deploying the website
#
PAGES!=            find news/*.md

LOWDOWN=                lowdown
SBLG=                   sblg
LOWDOWNOPT=             --html-no-escapehtml --html-no-skiphtml
WWWDIR=                 /var/www/herrhotzenplotz.de/gcli

.PHONY: all clean tutorial installwww
all: index.html atom.xml tutorial

index.html $(PAGES:.md=.html): index.xml news_template.xml $(PAGES:.md=.xml) screenshot.png
	$(SBLG) -s cmdline -t news_template.xml -L $(PAGES:.md=.xml)
	$(SBLG) -s rcmdline -t index.xml -o $@ $(PAGES:.md=.xml)

atom.xml: $(PAGES:.md=.xml) atom-template.xml
	$(SBLG) -s cmdline -o $@ -a $(PAGES:.md=.xml)

screenshot.png: ../screenshot.png
	cp ../screenshot.png .

.SUFFIXES: .md .html .xml
.md.xml:
	@echo "<article data-sblg-article=\"1\"" >$@
	@echo " data-sblg-tags=\"`lowdown -X tags $<`\">" >> $@
	@echo " <header>" >>$@
	@echo "  <h2>`$(LOWDOWN) -X title $<`</h2>" >>$@
	@echo "  <aside>`$(LOWDOWN) -X aside $<`</aside>" >>$@
	@echo "  <address>`$(LOWDOWN) -X author $<`</address>" >>$@
	@echo "  <time datetime=\"`$(LOWDOWN) -X date $<`\">`$(LOWDOWN) -X date $<`</time>" >>$@
	@echo " </header>" >>$@
	$(LOWDOWN) $(LOWDOWNOPT) $< >>$@
	@echo "</article>" >>$@

tutorial:
	$(MAKE) -C tutorial

clean:
	rm -f \
		tutorial/index.html \
		$(PAGES:.md=.xml) \
		$(PAGES:.md=.html) \
		screenshot.png
	$(MAKE) -C tutorial clean

installwww: all
	mkdir -p $(WWWDIR)
	install -d -o www -g www $(WWWDIR)/news
	install -m 0444 -o www -g www index.html atom.xml *.css $(WWWDIR)
	install -m 0444 -o www -g www $(PAGES:.md=.html) news/news.css $(WWWDIR)/news
	install -m 0444 -o www -g www screenshot.png $(WWWDIR)
	$(MAKE) -C tutorial WWWDIR=$(WWWDIR)/tutorial installwww
