#                                               -*- Autoconf -*-
# Process this file with autoconf to produce a configure script.
# configure.ac for ngspice-doc

# Copyright (C) Holger Vogt
#           (C) 2018 Carsten Schoenert <c.schoenert@...>
#
# This file is part of the ngspice-doc. Please see README and COPYING for
# terms of use.
#
# SPDX-License-Identifier:        CC-BY-SA-4.0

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
