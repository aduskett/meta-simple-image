FILESEXTRAPATHS:prepend:dvcu-devkit := "${THISDIR}/files:"

SRC_URI:append:dvcu-devkit = " \
    file://wpa_supplicant-wlan0.conf \
    file://wlan-disable-power-save.service \
"

SYSTEMD_PACKAGES:dvcu-devkit = "${PN}"

SYSTEMD_AUTO_ENABLE:dvcu-devkit = "enable"
SYSTEMD_SERVICE:${PN}:append:dvcu-devkit = " wpa_supplicant-nl80211@wlan0.service wlan-disable-power-save.service"

PACKAGECONFIG:append:dvcu-devkit = " openssl"

do_install:append:dvcu-devkit() {
   install -d ${D}${sysconfdir}/wpa_supplicant/
   install -D -m 600 ${UNPACKDIR}/wpa_supplicant-wlan0.conf ${D}${sysconfdir}/wpa_supplicant/
   sed "s%#WIFI_SSID#%${WIFI_SSID}%g" -i ${D}${sysconfdir}/wpa_supplicant/wpa_supplicant-wlan0.conf
   sed "s%#WIFI_PASSWORD#%${WIFI_PASSWORD}%g" -i ${D}${sysconfdir}/wpa_supplicant/wpa_supplicant-wlan0.conf
   install -d ${D}${sysconfdir}/systemd/system/multi-user.target.wants/
   ln -s ${systemd_unitdir}/system/wpa_supplicant@.service ${D}${sysconfdir}/systemd/system/multi-user.target.wants/wpa_supplicant@wlan0.service

   install -D -m 600 ${UNPACKDIR}/wlan-disable-power-save.service ${D}${systemd_system_unitdir}/wlan-disable-power-save.service
}
