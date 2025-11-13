find_package(PkgConfig)

PKG_CHECK_MODULES(PC_GR_MYTESTMODULE gnuradio-mytestmodule)

FIND_PATH(
    GR_MYTESTMODULE_INCLUDE_DIRS
    NAMES gnuradio/mytestmodule/api.h
    HINTS $ENV{MYTESTMODULE_DIR}/include
        ${PC_MYTESTMODULE_INCLUDEDIR}
    PATHS ${CMAKE_INSTALL_PREFIX}/include
          /usr/local/include
          /usr/include
)

FIND_LIBRARY(
    GR_MYTESTMODULE_LIBRARIES
    NAMES gnuradio-mytestmodule
    HINTS $ENV{MYTESTMODULE_DIR}/lib
        ${PC_MYTESTMODULE_LIBDIR}
    PATHS ${CMAKE_INSTALL_PREFIX}/lib
          ${CMAKE_INSTALL_PREFIX}/lib64
          /usr/local/lib
          /usr/local/lib64
          /usr/lib
          /usr/lib64
          )

include("${CMAKE_CURRENT_LIST_DIR}/gnuradio-mytestmoduleTarget.cmake")

INCLUDE(FindPackageHandleStandardArgs)
FIND_PACKAGE_HANDLE_STANDARD_ARGS(GR_MYTESTMODULE DEFAULT_MSG GR_MYTESTMODULE_LIBRARIES GR_MYTESTMODULE_INCLUDE_DIRS)
MARK_AS_ADVANCED(GR_MYTESTMODULE_LIBRARIES GR_MYTESTMODULE_INCLUDE_DIRS)
