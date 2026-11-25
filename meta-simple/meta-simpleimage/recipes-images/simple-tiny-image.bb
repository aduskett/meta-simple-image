SUMMARY = "Static busybox (init + mdev) initramfs, bundled into the kernel"
LICENSE = "MIT"

# Debug login: root with no password on the serial console.
IMAGE_FEATURES = " \
  allow-empty-password \
  allow-root-login \
  empty-root-password \
"

IMAGE_INSTALL = "packagegroup-core-boot"

inherit core-image
