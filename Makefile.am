# install and dist
dist_doc_DATA = manual.pdf

# dist
EXTRA_DIST  = manual.lyx Tables Images

MAINTAINERCLEANFILES = manual.pdf

BUILD_PDF = build_pdf

all: manual.pdf

manual.pdf:
    @$(MKDIR_P) $(top_builddir)/$(BUILD_PDF) ;\
        echo "building $(top_builddir)/$(BUILD_PDF)/manual.pdf" ;\
        lyx -E pdf2 $(BUILD_PDF)/manual.pdf $(top_srcdir)/manual.lyx

upload:
    chmod 664 manual.pdf
    scp manual.pdf web.sourceforge.net:htdocs/docs
    echo "ls -l htdocs/docs" | sftp web.sourceforge.net
