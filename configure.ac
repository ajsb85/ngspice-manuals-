#                                               -*- Autoconf -*-
# Process this file with autoconf to produce a configure script.

# To regenerate the configure script call
#    autoreconf  -vi

AC_INIT(ngspice-doc,29,[http://ngspice.sourceforge.net/bugrep.html])
AC_PREREQ(2.61)

AC_CONFIG_AUX_DIR(config)

AM_INIT_AUTOMAKE

AC_CHECK_PROG([LYX], lyx, [yes], [no], [$PATH])

if test "x$LYX" != "xyes"; then
   AC_MSG_ERROR([This package requires LyX!])
fi

AC_CONFIG_FILES([Makefile])
AC_OUTPUT
