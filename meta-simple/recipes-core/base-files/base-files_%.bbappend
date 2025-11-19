FILESEXTRAPATHS:prepend:scioteq-dvcu := "${THISDIR}/files:"

SRC_URI:append:scioteq-dvcu = " \
    file://fstab \
    file://motd \
"

do_install:append:scioteq-dvcu() {
    install -d ${D}${sysconfdir}
    install -m 0644 ${UNPACKDIR}/fstab ${D}${sysconfdir}/fstab
    install -m 0644 ${UNPACKDIR}/motd ${D}${sysconfdir}/motd
}
