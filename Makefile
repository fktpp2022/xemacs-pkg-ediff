# Makefile for ediff lisp code

# This file is part of XEmacs.

# XEmacs is free software; you can redistribute it and/or modify it
# under the terms of the GNU General Public License as published by the
# Free Software Foundation; either version 2, or (at your option) any
# later version.

# XEmacs is distributed in the hope that it will be useful, but WITHOUT
# ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
# FITNESS FOR A PARTICULAR PURPOSE.  See the GNU General Public License
# for more details.

# You should have received a copy of the GNU General Public License
# along with XEmacs; see the file COPYING.  If not, write to
# the Free Software Foundation, Inc., 59 Temple Place - Suite 330,
# Boston, MA 02111-1307, USA.

VERSION = 1.84
AUTHOR_VERSION = 2.75
MAINTAINER = Michael Kifer <kifer@cs.sunysb.edu>
PACKAGE = ediff
PKG_TYPE = regular
REQUIRES = pcl-cvs elib dired xemacs-base edebug prog-modes gnus tramp \
           vc sh-script
CATEGORY = standard

ELCS = ediff-diff.elc ediff-help.elc ediff-hook.elc ediff-init.elc \
	ediff-merg.elc ediff-mult.elc ediff-ptch.elc ediff-tbar.elc \
	ediff-util.elc ediff-vers.elc ediff-wind.elc ediff.elc
EXTRA_SOURCES = README

STANDARD_DOCS = t

DATA_FILES = $(shell echo etc/*.x??)
DATA_DEST = $(PACKAGE)

include ../../XEmacs.rules
