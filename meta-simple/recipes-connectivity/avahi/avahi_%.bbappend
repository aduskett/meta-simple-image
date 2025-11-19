FILESEXTRAPATHS:prepend:scioteq-dvcu := "${THISDIR}/files:"

SRC_URI:append:scioteq-dvcu = " \
    file://avahi-daemon.conf \
"

do_install:append:scioteq-dvcu() {
    install -d ${D}${sysconfdir}/avahi
    install -m 644 ${UNPACKDIR}/avahi-daemon.conf ${D}${sysconfdir}/avahi/avahi-daemon.conf
}
