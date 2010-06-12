all :
	@echo "You can:"
	@echo "  make manual.pdf     if you have lyx installed"
	@echo "  make upload         if you are a ngspice maintainer"

# necessairy debian packages
#  lyx, texlive-lang-greek, many more

manual.pdf : manual.lyx
	rm -f $@
	lyx --export pdf2 $<

upload:
	chmod 664 manual.pdf
	scp manual.pdf web.sourceforge.net:htdocs/docs
	echo "ls -l htdocs/docs" | sftp web.sourceforge.net
