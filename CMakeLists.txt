# ediff - Interface over GNU patch.
cmake_minimum_required(VERSION 3.16)

if(NOT DEFINED XEMACS_PKG_INSTALL_PREFIX)
  project(xemacs-pkg-ediff VERSION 1.84 LANGUAGES NONE)
  list(APPEND CMAKE_MODULE_PATH "${CMAKE_CURRENT_SOURCE_DIR}/../../cmake")
  find_package(XEmacs REQUIRED)
  include(XEmacsPackage)
  set(XEMACS_PKG_INSTALL_PREFIX "share/xemacs/xemacs-packages")
  set(XEMACS_PKG_SOURCE_DIR_ediff "${CMAKE_CURRENT_SOURCE_DIR}" CACHE INTERNAL "")
endif()

file(GLOB _data_files "${CMAKE_CURRENT_SOURCE_DIR}/etc/*.xbm" "${CMAKE_CURRENT_SOURCE_DIR}/etc/*.xpm")

xemacs_add_package(
  NAME ediff
  VERSION 1.84
  PKG_TYPE regular
  CATEGORY standard
  REQUIRES pcl-cvs elib dired xemacs-base edebug prog-modes gnus tramp
    vc sh-script
  MAINTAINER "Michael Kifer <kifer@cs.sunysb.edu>"
  AUTHOR_VERSION 2.75

  ELCS
    ediff-diff.elc ediff-help.elc ediff-hook.elc ediff-init.elc
    ediff-merg.elc ediff-mult.elc ediff-ptch.elc ediff-tbar.elc
    ediff-util.elc ediff-vers.elc ediff-wind.elc ediff.elc

  EXTRA_SOURCES README

  STANDARD_DOCS

  DATA_FILES ${_data_files}
  DATA_DEST "ediff"
)
