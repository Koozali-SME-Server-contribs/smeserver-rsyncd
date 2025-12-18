COMMON_URL := https://src.koozali.org/smeserver/common.git
NAME := smeserver-rsyncd
SPECFILE = $(firstword $(wildcard *.spec))

define find-makefile-common
for d in common ../common ../../common ; do if [ -f $$d/Makefile.common ] ; then git pull $$d ; echo "$$d/Makefile.common" ; fi ; done
endef

MAKEFILE_COMMON := $(shell $(find-makefile-common))

ifeq ($(MAKEFILE_COMMON),)
# attept a checkout
define checkout-makefile-common
test -f .git/config && { git clone $(COMMON_URL) "../common" && echo "../common/Makefile.common" ; } || { echo "ERROR: I can't figure out how to clone the 'common' module." ; exit -1 ; } >&2
endef

MAKEFILE_COMMON := $(shell $(checkout-makefile-common))
endif

include $(MAKEFILE_COMMON)
