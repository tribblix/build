#!/bin/sh
#
# SPDX-License-Identifier: CDDL-1.0
#
# build script for "GNU Smalltalk" or "gst"
# contributed Dec 2026 to Tribblix build by David Stes
#
# see http://smalltalk.gnu.org for more info
# download from http://ftp.gnu.org/gnu/smalltalk/smalltalk-3.2.5.tar.gz
# and place the downloaded file in $THOME/tarballs
# checksums.txt should have
# smalltalk-3.2.5.tar.gz 06e574e818ec49f0555d948ae53b1453d8c1df59ef597dad911a4fd1ffba1cce
#
# original author of GNU Smalltalk was Steve Byrne (then at Sunsoft)
# development of GNU Smalltalk seems rather passive since 2013
#
# "The Smalltalk Report" June 1992 Vol I Number 8 issue by Steve Byrne
# discusses the use of Emacs as a Smalltalk class browser
#
# recent emacs (25+) has integrated Smalltalk support from ELPA
# M-x package-install smalltalk-mode
#
# VisualGST or gst-browser requires gtk2

# gst requires GNU tools like gcc (compiles only with gcc), gawk ...
# must specify +gnu to add /usr/gnu/bin to PATH for configure and build
# also libtool pkg-config must be installed for configure and build to work

# gst can be built 64-bit but I think a 32bit version currently makes sense
# GNU smalltalk uses 'int' (4 bytes) as object ID (also in 64bit case)

# add ac_cv_header_sqlite3_h=no to disable the dbd-sqlite package
# add ac_cv_header_expat_h=no to disable the xml/expat package
# add ac_cv_header_zlib_h=no to disable the zlib package
# add gst_cv_opengl_libs=no to disable the opengl package
#
# additional flags may be required to disable the many optional packages
# such as Postgres,DBI/DBD,MySql,SDL
# avoid TRIBgnu-libiconv dependency by using --with-libiconv-prefix=/usr
# use /usr/bin/iconv instead of /usr/gnu/bin/iconv

# build latest stable (very old) release 3.2.5 + some patches from 3.2.91
# and a patch posted by Tino Calache
# see the file $THOME/patches/smalltalk-3.2.5.0.pls for the list of patches

env TRIBBLIX_CFLAGS='-std=gnu17 -fpermissive' ${THOME}/build/dobuild +gnu +32 smalltalk-3.2.5 -P /usr/gnu -C "--without-readline --with-gmp --with-libiconv-prefix=/usr --without-emacs --disable-generational-gc --without-x --with-system-ffi=no --with-system-libltdl=no --with-tk=no --with-tcl=no --enable-gtk=no ac_cv_header_sqlite3_h=no ac_cv_header_expat_h=no ac_cv_header_zlib_h=no gst_cv_opengl_libs=no"
${THOME}/build/genpkg TRIBgnu-smalltalk smalltalk-3.2.5
