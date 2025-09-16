#!/bin/sh

if [ x$1 = "xIntel" ]; then
    sed -i 's/^DEFS = .*/& -DIFORT/' $2/Makefile
fi

# Ensure cfortran.h gets the correct environment define when using GNU
if [ x$1 = "xGNU" ]; then
    # Prefer to append to CPPFLAGS/DEFS if present; fall back to CFLAGS
    if grep -q '^DEFS = ' "$2/Makefile"; then
        sed -i 's/^DEFS = .*/& -Df2cFortran/' "$2/Makefile"
    elif grep -q '^CPPFLAGS = ' "$2/Makefile"; then
        sed -i 's/^CPPFLAGS = .*/& -Df2cFortran/' "$2/Makefile"
    else
        sed -i 's/^CFLAGS = .*/& -Df2cFortran/' "$2/Makefile"
    fi
fi
