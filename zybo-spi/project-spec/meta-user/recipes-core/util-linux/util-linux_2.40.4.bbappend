FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI:append:class-native = " file://util-linux-lsfd-bsearch-c23.patch"
