FILESEXTRAPATHS:prepend:scioteq-dvcu := "${THISDIR}/files:"

SRC_URI:append:scioteq-dvcu = " \
    file://sshd_config \
    file://sshd.service \
    file://sshdgenkeys.service \
"

do_install:append:scioteq-dvcu() {
    install -d ${D}${sysconfdir}/ssh
    install -m 0644 ${UNPACKDIR}/sshd_config ${D}${sysconfdir}/ssh/sshd_config
    install -m 0644 ${UNPACKDIR}/sshd_config ${D}${sysconfdir}/ssh/sshd_config_readonly
    install -d ${D}${sysconfdir}/systemd/system/multi-user.target.wants/
    ln -s ${systemd_unitdir}/system/sshd.service ${D}${sysconfdir}/systemd/system/multi-user.target.wants/sshd.service
}

PACKAGECONFIG:append:scioteq-dvcu = " systemd-sshd-service-mode"
PACKAGECONFIG:remove:scioteq-dvcu = " systemd-sshd-socket-mode"
