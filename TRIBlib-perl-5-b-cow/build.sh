#!/bin/sh
#
# SPDX-License-Identifier: CDDL-1.0
#
${THOME}/build/unpack B-COW-0.007
cd B-COW-0.007
perl Makefile.PL
make
cd ..
${THOME}/build/genpkg TRIBlib-perl-5-b-cow B-COW-0.007
