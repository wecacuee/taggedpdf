all: main.pdf main-pdf-tags.xml main-report.html
%.pdf: %.tex
	lualatex $<

%-pdf-tags.xml: %.tex
	show-pdf-tags $< > $@

%-report.html: %.pdf
	verapdf --format html $< > $@
