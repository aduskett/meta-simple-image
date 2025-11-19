FILESEXTRAPATHS:prepend:scioteq-dvcu := "${THISDIR}/files:"

SRC_URI:append:scioteq-dvcu = " \
    file://eth0.network \
    file://wlan.network \
"

SRC_URI:append:dvcu = " \
    file://lan.network \
"

do_install:append:scioteq-dvcu() {
    install -d ${D}${sysconfdir}/systemd/network
    install -m 0644 ${UNPACKDIR}/eth0.network ${D}${sysconfdir}/systemd/network
    install -m 0644 ${UNPACKDIR}/wlan.network ${D}${sysconfdir}/systemd/network
}

do_install:append:dvcu() {
    install -d ${D}${sysconfdir}/systemd/network
    install -m 0644 ${UNPACKDIR}/lan.network ${D}${sysconfdir}/systemd/network
}

PACKAGECONFIG:append:scioteq-dvcu = " hostnamed networkd resolved timedated timesyncd"
