#!/bin/sh

sed -i "
s,\.\./\.\.,$1,; s,\$(INSTALLDIR),$2,
s/^incl.*/#&/
s/(AR)/(AR) rc/
/ *SHELL.*/a \RANLIB = ranlib
" $3/makefile

#fix compile error for conflicting log2 function
sed -i "s/log2/log2_func/g" $3/*

mkdir -p $2/include
mkdir -p $2/lib
mkdir -p $2/bin
