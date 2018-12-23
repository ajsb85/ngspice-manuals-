# install and dist
dist_doc_DATA = manual.pdf

# dist
EXTRA_DIST  = manual.lyx Tables Images

MAINTAINERCLEANFILES = manual.pdf

BUILD_PDF = build_pdf
BUILD_HTML = build_html

all: manual.pdf manual.html

manual.pdf:
    @$(MKDIR_P) $(top_builddir)/$(BUILD_PDF) ;\
        echo "building $(top_builddir)/$(BUILD_PDF)/manual.pdf" ;\
        lyx -E pdf2 $(BUILD_PDF)/manual.pdf $(top_srcdir)/manual.lyx

manual.html:
    @$(MKDIR_P) $(top_builddir)/$(BUILD_HTML) ;\
        echo "building $(top_builddir)/$(BUILD_HTML)/manual.xhtml" ;\
        lyx -E xhtml $(BUILD_HTML)/manual.html $(top_srcdir)/manual.lyx

install-pdf-am: manual.pdf
    $(MKDIR_P) $(DESTDIR)$(docdir) || exit 1
    cp -a -f $(top_builddir)/$(BUILD_PDF)/manual.pdf $(DESTDIR)$(docdir)

install-html-am: manual.html
    $(MKDIR_P) $(DESTDIR)$(docdir)/html || exit 1
    cp -a -f $(top_builddir)/$(BUILD_HTML)/* $(DESTDIR)$(htmldir)/html

install-data-am: install-pdf-am install-html-am

uninstall-am:
    rm -rf $(DESTDIR)$(docdir) $(DESTDIR)$(htmldir)

clean-local:
    rm -rf $(top_builddir)/$(BUILD_PDF)
    rm -rf $(top_builddir)/$(BUILD_HTML)

distclean-local: clean-local

upload:
    chmod 664 manual.pdf
    scp manual.pdf web.sourceforge.net:htdocs/docs
    echo "ls -l htdocs/docs" | sftp web.sourceforge.net
