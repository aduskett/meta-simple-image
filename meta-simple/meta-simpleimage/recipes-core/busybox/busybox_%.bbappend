FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

# One statically linked binary: no libc in the rootfs, no suid/nosuid split.
SRC_URI += "file://static.cfg"
BUSYBOX_SPLIT_SUID = "0"
