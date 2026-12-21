#!/bin/sh
#
# SPDX-License-Identifier: CDDL-1.0
#
${THOME}/build/unpack Params-SomeUtil-1.12
cd Params-SomeUtil-1.12
perl Makefile.PL
make
cd ..
${THOME}/build/genpkg TRIBlib-perl-5-params-someutil Params-SomeUtil-1.12
