FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI += " \
    file://gcc-libcody-cxx20.patch \
    file://gcc-safe-ctype-headers.patch \
"
