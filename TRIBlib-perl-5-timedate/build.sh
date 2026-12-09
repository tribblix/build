#!/bin/sh
#
# SPDX-License-Identifier: CDDL-1.0
#
${THOME}/build/unpack TimeDate-2.36
cd TimeDate-2.36
perl Makefile.PL
make
cd ..
${THOME}/build/genpkg TRIBlib-perl-5-timedate TimeDate-2.36
