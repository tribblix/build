#!/bin/sh
#
# SPDX-License-Identifier: CDDL-1.0
#
# Note 2.1.x, as 2.2.x has regressions in the transition from QPDF to PDFio
#
env TRIBBLIX_CFLAGS=-D_XPG6 $THOME/build/dobuild -64only libcupsfilters-2.1.2 -C --disable-dbus
${THOME}/build/genpkg TRIBlibcupsfilters libcupsfilters-2.1.2
