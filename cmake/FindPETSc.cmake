# - Find the PETSC include files and librariers
#
# This module defines
#  PETSC_INCLUDE_DIR, where to find include files, etc.
#  PETSC_LIBRARIES, the libraries to link against to use PETSC.
#  PETSC_DEFINITIONS - You should add_definitons(${PETSC_DEFINITIONS}) before
#  compiling
#  PETSC_FOUND, If false, do not try to use PETSC.
# also defined, but not for general use are
# None of the above will be defined unles PETSC can be found.
#

#=============================================================================
# Copyright 2014 Dan Jonsson <dan.jonsson@uit.no>
#
# Distributed under the OSI-approved BSD License (the "License");
# see accompanying file Copyright.txt for details.
#
# This software is distributed WITHOUT ANY WARRANTY; without even the
# implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
# See the License for more information.
#=============================================================================
# (To distributed this file outside of CMake, substitute the full
#  License text for the above reference.)

if (PETSC_INCLUDE_DIR AND PETSC_LIBRARIES)
    set(PETSC_FIND_QUIETLY TRUE)
endif ()

find_path(PETSC_INCLUDE_DIR
    NAMES petsc.h
    PATHS ${PETSC_ROOT} $ENV{PETSC_ROOT} $ENV{PETSC_DIR}
    PATH_SUFFIXES include
    NO_DEFAULT_PATH
    )
find_path(PETSC_INCLUDE_DIR petsc.h)

find_library(PETSC_LIBRARIES petsc
    PATHS ${PETSC_ROOT} $ENV{PETSC_ROOT} $ENV{PETSC_DIR} $ENV{PETSC_ARCH}
    PATH_SUFFIXES lib
    NO_DEFAULT_PATH
    )
find_library(PETSC_LIBRARIES petsc)

find_path(PETSC_LIBRARY_DIR
    NAMES libpetsc.so libpetsc.a
    PATHS ${PETSC_ROOT} $ENV{PETSC_ROOT} $ENV{PETSC_DIR} $ENV{PETSC_ARCH}
    PATH_SUFFIXES lib lib64
    )

include(FindPackageHandleStandardArgs)
find_package_handle_standard_args(PETSC DEFAULT_MSG
    PETSC_INCLUDE_DIR 
    PETSC_LIBRARIES
    PETSC_LIBRARY_DIR
    )

mark_as_advanced(
    PETSC_INCLUDE_DIR 
    PETSC_LIBRARIES
    PETSC_LIBRARY_DIR
    )
