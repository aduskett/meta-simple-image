SUMMARY = "Simple testing image"

IMAGE_FEATURES = " \
  allow-empty-password \
  allow-root-login \
  empty-root-password \
"

IMAGE_INSTALL = " \
  busybox \
  dnf \
  os-release \
"

# IMAGE_INIT_MANAGER  = "systemd"

inherit core-image
