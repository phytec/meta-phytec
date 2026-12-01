FILESEXTRAPATHS:prepend := "${THISDIR}/${BPN}:"

SRC_URI = "git://git.phytec.de/linux-stm32mp;protocol=git;branch=v${LINUX_VERSION}-phy"
SRCREV = "472b7433a628dfb54ae9594d55d23eae8b5e7b55"

LINUX_RELEASE = "r1-phy1"

S = "${UNPACKDIR}/${BB_GIT_DEFAULT_DESTSUFFIX}"

# -------------------------------------------------------------
# Defconfig
#
KERNEL_CONFIG_FRAGMENTS:append:stm32mpcommon = " ${UNPACKDIR}/fragments/${LINUX_VERSION}/fragment-06-rtc.config"
KERNEL_CONFIG_FRAGMENTS:append:stm32mpcommon = " ${UNPACKDIR}/fragments/${LINUX_VERSION}/fragment-07-eeprom.config"
KERNEL_CONFIG_FRAGMENTS:append:stm32mpcommon = " ${UNPACKDIR}/fragments/${LINUX_VERSION}/fragment-08-spi-nor.config"
KERNEL_CONFIG_FRAGMENTS:append:stm32mpcommon = " ${UNPACKDIR}/fragments/${LINUX_VERSION}/fragment-09-audio.config"
KERNEL_CONFIG_FRAGMENTS:append:stm32mp1common = " ${UNPACKDIR}/fragments/${LINUX_VERSION}/fragment-10-peb-hdmi.config"
KERNEL_CONFIG_FRAGMENTS:append:stm32mp1common = " ${UNPACKDIR}/fragments/${LINUX_VERSION}/fragment-11-wifi-r8712u-support.config"
KERNEL_CONFIG_FRAGMENTS:append:stm32mpcommon = " ${UNPACKDIR}/fragments/${LINUX_VERSION}/fragment-12-add-dp83867-phy-support.config"
KERNEL_CONFIG_FRAGMENTS:append:stm32mpcommon = " ${UNPACKDIR}/fragments/${LINUX_VERSION}/fragment-13-add-led-pca9x.config"
KERNEL_CONFIG_FRAGMENTS:append:stm32mp1common = " ${UNPACKDIR}/fragments/${LINUX_VERSION}/fragment-14-RPI-screen.config"
KERNEL_CONFIG_FRAGMENTS:append:stm32mp1common = " ${UNPACKDIR}/fragments/${LINUX_VERSION}/fragment-15-camera-mt9v032.config"
KERNEL_CONFIG_FRAGMENTS:append:stm32mpcommon = " ${UNPACKDIR}/fragments/${LINUX_VERSION}/fragment-16-camera-ar0144.config"
KERNEL_CONFIG_FRAGMENTS:append:stm32mp1common = " ${UNPACKDIR}/fragments/${LINUX_VERSION}/fragment-17-phy-dp83826.config"
KERNEL_CONFIG_FRAGMENTS:append:stm32mp1common = " ${UNPACKDIR}/fragments/${LINUX_VERSION}/fragment-18-resistive-touch.config"
KERNEL_CONFIG_FRAGMENTS:append:stm32mp1common = " ${UNPACKDIR}/fragments/${LINUX_VERSION}/fragment-19-capacitive-touch.config"
KERNEL_CONFIG_FRAGMENTS:append:stm32mp2common = " ${UNPACKDIR}/fragments/${LINUX_VERSION}/fragment-20-display-bridge.config"
KERNEL_CONFIG_FRAGMENTS:append:stm32mp2common = " ${UNPACKDIR}/fragments/${LINUX_VERSION}/fragment-21-gpio-expander.config"
KERNEL_CONFIG_FRAGMENTS:append:stm32mp2common = " ${UNPACKDIR}/fragments/${LINUX_VERSION}/fragment-22-spi-adc.config"
KERNEL_CONFIG_FRAGMENTS:append:stm32mp2common = " ${@bb.utils.contains('MACHINE_FEATURES','tpm2','${UNPACKDIR}/fragments/${LINUX_VERSION}/fragment-23-tpm.config','', d)}"
KERNEL_CONFIG_FRAGMENTS:append:stm32mp2common = " ${UNPACKDIR}/fragments/${LINUX_VERSION}/fragment-24-sensor-tmp.config"

# Configs fragments from meta-st-stm32mp
SRC_URI += "file://fragments/fragment-03-systemd.config"
SRC_URI += "file://fragments/fragment-04-modules.config"
SRC_URI += "file://features/optional-fragment-05-signature.config"
SRC_URI += "file://features/optional-fragment-06-nosmp.config"
SRC_URI += "file://features/optional-fragment-07-efi.config"
SRC_URI += "file://features/optional-fragment-07-efi-stm32mp1.config"
SRC_URI += "file://features/optional-fragment-08-disable-etnaviv.config"
# Configs fragments from meta-phytec
SRC_URI += "file://${LINUX_VERSION}/fragment-06-rtc.config;subdir=fragments"
SRC_URI += "file://${LINUX_VERSION}/fragment-07-eeprom.config;subdir=fragments"
SRC_URI += "file://${LINUX_VERSION}/fragment-08-spi-nor.config;subdir=fragments"
SRC_URI += "file://${LINUX_VERSION}/fragment-09-audio.config;subdir=fragments"
SRC_URI += "file://${LINUX_VERSION}/fragment-10-peb-hdmi.config;subdir=fragments"
SRC_URI += "file://${LINUX_VERSION}/fragment-11-wifi-r8712u-support.config;subdir=fragments"
SRC_URI += "file://${LINUX_VERSION}/fragment-12-add-dp83867-phy-support.config;subdir=fragments"
SRC_URI += "file://${LINUX_VERSION}/fragment-13-add-led-pca9x.config;subdir=fragments"
SRC_URI += "file://${LINUX_VERSION}/fragment-14-RPI-screen.config;subdir=fragments"
SRC_URI += "file://${LINUX_VERSION}/fragment-15-camera-mt9v032.config;subdir=fragments"
SRC_URI += "file://${LINUX_VERSION}/fragment-16-camera-ar0144.config;subdir=fragments"
SRC_URI += "file://${LINUX_VERSION}/fragment-17-phy-dp83826.config;subdir=fragments"
SRC_URI += "file://${LINUX_VERSION}/fragment-18-resistive-touch.config;subdir=fragments"
SRC_URI += "file://${LINUX_VERSION}/fragment-19-capacitive-touch.config;subdir=fragments"
SRC_URI += "file://${LINUX_VERSION}/fragment-20-display-bridge.config;subdir=fragments"
SRC_URI += "file://${LINUX_VERSION}/fragment-21-gpio-expander.config;subdir=fragments"
SRC_URI += "file://${LINUX_VERSION}/fragment-22-spi-adc.config;subdir=fragments"
SRC_URI += "file://${LINUX_VERSION}/fragment-23-tpm.config;subdir=fragments"
SRC_URI += "file://${LINUX_VERSION}/fragment-24-sensor-tmp.config;subdir=fragments"

# ----------------------------------------------------------------------
# Configure devupstream class usage to get the HEAD of PHYTEC git branch
# ----------------------------------------------------------------------
DEFAULT_PREFERENCE = "${@bb.utils.contains('STM32MP_SOURCE_SELECTION', 'phytec-dev', '-1', '1', d)}"

SRC_URI:class-devupstream = "git://git.phytec.de/linux-stm32mp;protocol=git;branch=v${LINUX_VERSION}-phy"
SRCREV:class-devupstream = "${AUTOREV}"

# Don't forget to add/del for devupstream
# Configs fragments from meta-st-stm32mp
# Don't forget to add/del for devupstream
SRC_URI:class-devupstream += "file://fragments/fragment-03-systemd.config"
SRC_URI:class-devupstream += "file://fragments/fragment-04-modules.config"
SRC_URI:class-devupstream += "file://features/optional-fragment-05-signature.config"
SRC_URI:class-devupstream += "file://features/optional-fragment-06-nosmp.config"
SRC_URI:class-devupstream += "file://features/optional-fragment-07-efi.config"
SRC_URI:class-devupstream += "file://features/optional-fragment-08-disable-etnaviv.config"

# Configs fragments from meta-phytec
SRC_URI:class-devupstream += "file://${LINUX_VERSION}/fragment-06-rtc.config;subdir=fragments"
SRC_URI:class-devupstream += "file://${LINUX_VERSION}/fragment-07-eeprom.config;subdir=fragments"
SRC_URI:class-devupstream += "file://${LINUX_VERSION}/fragment-08-spi-nor.config;subdir=fragments"
SRC_URI:class-devupstream += "file://${LINUX_VERSION}/fragment-09-audio.config;subdir=fragments"
SRC_URI:class-devupstream += "file://${LINUX_VERSION}/fragment-10-peb-hdmi.config;subdir=fragments"
SRC_URI:class-devupstream += "file://${LINUX_VERSION}/fragment-11-wifi-r8712u-support.config;subdir=fragments"
SRC_URI:class-devupstream += "file://${LINUX_VERSION}/fragment-12-add-dp83867-phy-support.config;subdir=fragments"
SRC_URI:class-devupstream += "file://${LINUX_VERSION}/fragment-13-add-led-pca9x.config;subdir=fragments"
SRC_URI:class-devupstream += "file://${LINUX_VERSION}/fragment-14-RPI-screen.config;subdir=fragments"
SRC_URI:class-devupstream += "file://${LINUX_VERSION}/fragment-15-camera-mt9v032.config;subdir=fragments"
SRC_URI:class-devupstream += "file://${LINUX_VERSION}/fragment-16-camera-ar0144.config;subdir=fragments"
SRC_URI:class-devupstream += "file://${LINUX_VERSION}/fragment-17-phy-dp83826.config;subdir=fragments"
SRC_URI:class-devupstream += "file://${LINUX_VERSION}/fragment-18-resistive-touch.config;subdir=fragments"
SRC_URI:class-devupstream += "file://${LINUX_VERSION}/fragment-19-capacitive-touch.config;subdir=fragments"
SRC_URI:class-devupstream += "file://${LINUX_VERSION}/fragment-20-display-bridge.config;subdir=fragments"
SRC_URI:class-devupstream += "file://${LINUX_VERSION}/fragment-21-gpio-expander.config;subdir=fragments"
SRC_URI:class-devupstream += "file://${LINUX_VERSION}/fragment-22-spi-adc.config;subdir=fragments"
SRC_URI:class-devupstream += "file://${LINUX_VERSION}/fragment-23-tpm.config;subdir=fragments"
SRC_URI:class-devupstream += "file://${LINUX_VERSION}/fragment-24-sensor-tmp.config;subdir=fragments"

# add modules dependency
SRC_URI:append:arm = " file://stm32mp1-snd.conf;subdir=modprobe.d/"
SRC_URI:append:aarch32 = " file://stm32mp2_ucsi.conf;subdir=modprobe.d/"
SRC_URI:append:aarch64 = " file://stm32mp2_ucsi.conf;subdir=modprobe.d/"
SRC_URI:append:aarch32 = " file://stm32mp2_uio.conf;subdir=modprobe.d/"
SRC_URI:append:aarch64 = " file://stm32mp2_uio.conf;subdir=modprobe.d/"
SRC_URI:append:arm = " file://stm32mp_uvcvideo.conf;subdir=modprobe.d/"
SRC_URI:append:aarch64 = " file://stm32mp_uvcvideo.conf;subdir=modprobe.d/"

# ------------------------------------------------------------------------
# Build dtb with symbols to allow bootloader to apply device tree overlays
# ------------------------------------------------------------------------
KERNEL_EXTRA_ARGS += "${@bb.utils.contains('MACHINE_FEATURES', 'phy-expansions', "DTC_FLAGS='-@'", '', d)}"

# -------------------------------------------------------------------------
# Create a symbolic link of the main device tree to get a generic file name
# -------------------------------------------------------------------------
DTS_FILE = "oftree"
BOOTENV_FILE = "overlays.txt"

do_deploy:append() {
    first_dts=$(echo "${KERNEL_DEVICETREE}" | awk ' { print $1 } ' | cut -d'/' -f2)
    ln -sf ${first_dts} ${DEPLOYDIR}/${DTS_FILE}
}

do_install[depends] += "phytec-bootenv:do_deploy"

do_install:append() {
    first_dts=$(echo "${KERNEL_DEVICETREE}" | awk ' { print $1 } ')
    ln -sf ${first_dts} ${KERNEL_OUTPUT_DIR}/dts/${DTS_FILE}
    install -m 0644 ${KERNEL_OUTPUT_DIR}/dts/${DTS_FILE} ${D}/${KERNEL_DTBDEST}

    install -m 0644 ${DEPLOY_DIR_IMAGE}/${BOOTENV_FILE} ${D}/${KERNEL_DTBDEST}
}

FILES:${KERNEL_PACKAGE_NAME}-devicetree += "/${KERNEL_DTBDEST}/${DTS_FILE} /${KERNEL_DTBDEST}/${BOOTENV_FILE}"
