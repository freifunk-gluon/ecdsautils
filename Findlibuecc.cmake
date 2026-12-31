# Defines the following variables:
#  libuecc_FOUND
#  libuecc_INCLUDE_DIR
#  libuecc_LIBRARIES
#  libuecc_CFLAGS_OTHER
#  libuecc_LDFLAGS_OTHER


find_package(PkgConfig REQUIRED QUIET)

pkg_check_modules(_LIBUECC libuecc>=6)

find_path(libuecc_INCLUDE_DIR NAMES libuecc/ecc.h HINTS ${_LIBUECC_INCLUDE_DIRS} NO_CMAKE_FIND_ROOT_PATH)
find_path(libuecc_INCLUDE_DIR NAMES libuecc/ecc.h HINTS ${_LIBUECC_INCLUDE_DIRS})

find_library(libuecc_LIBRARIES NAMES uecc HINTS ${_LIBUECC_LIBRARY_DIRS} NO_CMAKE_FIND_ROOT_PATH)
find_library(libuecc_LIBRARIES NAMES uecc HINTS ${_LIBUECC_LIBRARY_DIRS})

set(libuecc_CFLAGS_OTHER "${_LIBUECC_CFLAGS_OTHER}" CACHE STRING "Additional compiler flags for libuecc")
set(libuecc_LDFLAGS_OTHER "${_LIBUECC_LDFLAGS_OTHER}" CACHE STRING "Additional linker flags for libuecc")

find_package_handle_standard_args(libuecc REQUIRED_VARS libuecc_LIBRARIES libuecc_INCLUDE_DIR)
mark_as_advanced(libuecc_INCLUDE_DIR libuecc_LIBRARIES libuecc_CFLAGS_OTHER libuecc_LDFLAGS_OTHER)
