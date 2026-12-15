require phytec-machine-common.inc

# Common settings for PHYTEC's i.MX93 boards
require conf/machine/include/arm/armv8-2a/tune-cortexa55.inc

PREFERRED_PROVIDER_virtual/bootloader ?= "u-boot-phytec-imx"
PREFERRED_PROVIDER_virtual/bootloader:use-mainline-bsp ?= "u-boot-master"
PREFERRED_PROVIDER_virtual/kernel ?= "linux-phytec-imx"
PREFERRED_PROVIDER_virtual/kernel:use-mainline-bsp ?= "linux-yocto-dev"

CYCLONEDX_EXTRA_RUNTIME_RECIPES = " \
    ${PREFERRED_PROVIDER_virtual/bootloader} \
    ${@bb.utils.contains("MACHINE_FEATURES", "optee", "optee-os","", d)} \
    ${IMX_EXTRA_FIRMWARE} \
    imx-atf \
"

# Don't install kernelimage to rootfs
RRECOMMENDS:${KERNEL_PACKAGE_NAME}-base = ""

# Wic
IMAGE_CLASSES += "wic-helper"
IMAGE_CLASSES:append:mx93-nxp-bsp = " wic-bootenv-helper"
WKS_FILES:mx93-generic-bsp ?= "imx9-sdimage.wks"
WKS_BOOTIMAGESIZE ?= "64"

# MMC user area bootloader image offset
BOOTLOADER_SEEK:mx93-generic-bsp ?= "32"
# eMMC boot partition bootloader image offset
BOOTLOADER_SEEK_EMMC:mx93-generic-bsp ?= "0"
# Device information used by RAUC and some of its dependencies
EMMC_DEV:mx93-generic-bsp ?= "0"

IMAGE_BOOT_FILES = "fitImage overlays.txt boot.scr.uimg"
IMAGE_BOOT_FILES:mx93-nxp-bsp = "${@bb.utils.contains('DISTRO_FEATURES', 'secureboot', \
    'fitImage boot.scr.uimg', \
    'fitImage overlays.txt boot.scr.uimg', d)}"

UBOOT_ARCH = "arm64"
UBOOT_BINARY:use-mainline-bsp = "flash.bin"
UBOOT_LOADADDRESS = "0x88000000"
UBOOT_ENTRYPOINT = "0x88000000"
UBOOT_DTB_LOADADDRESS = "0x8A380000"
UBOOT_DTBO_LOADADDRESS = "0x8A440000"
UBOOT_PROVIDES_BOOT_CONTAINER:use-mainline-bsp = "1"

KERNEL_CLASSES += "kernel-fit-extra-artifacts"
KERNEL_DEPLOY_DEPEND = "linux-yocto-fitimage:do_deploy"

# TFA
IMX_DEFAULT_ATF_PROVIDER:use-mainline-bsp ?= "trusted-firmware-a"
TFA_BUILD_TARGET = "bl31"
TFA_PLATFORM = "${ATF_PLATFORM}"

INITRAMFS_MAXSIZE = "262144"

# M33 core demos (bootaux)
WKS_FILE_DEPENDS:append:use-nxp-bsp = " imx-m33-demos"
IMX_M33_DEMO_INSTALL ??= " \
    imx93-11x11-evk_m33_TCM_rpmsg_lite_str_echo_rtos.bin \
    imx93-11x11-evk_m33_TCM_rpmsg_lite_pingpong_rtos_linux_remote.bin \
    imx93-11x11-evk_m33_TCM_power_mode_switch.bin \
"
IMAGE_BOOT_FILES:append:use-nxp-bsp = "${IMX_M33_DEMO_INSTALL}"

# partup
IMAGE_CLASSES += "image-types-partup"
require partup-layout-config.inc

IMAGE_FSTYPES = " \
    ${@bb.utils.contains('DISTRO_FEATURES', 'rauc', '', 'tar.gz wic.xz wic.bmap', d)} \
    partup \
"

MACHINE_FEATURES += "optee wifi bluetooth"
MACHINE_FEATURES:remove:use-mainline-bsp = " optee"

QEMUVERSION = "8.2%"

# Use standard wifi tools, not the ones from meta-summit-radio
PREFERRED_PROVIDER_wpa-supplicant ??= "wpa-supplicant"
PREFERRED_RPROVIDER_wpa-supplicant ??= "wpa-supplicant"
PREFERRED_RPROVIDER_wpa-supplicant-cli ??= "wpa-supplicant"
PREFERRED_RPROVIDER_wpa-supplicant-passphrase ??= "wpa-supplicant"
PREFERRED_RPROVIDER_wireless-regdb-static ??= "wireless-regdb"
PREFERRED_RPROVIDER_hostapd ??= "hostapd"
