inherit phygittag ti-sdk-version-check
require recipes-bsp/u-boot/u-boot-common.inc
require recipes-bsp/u-boot/u-boot.inc
require u-boot-phytec-ti.inc
require u-boot-common-phytec.inc

LICENSE = "GPL-2.0-or-later"
LIC_FILES_CHKSUM = "file://Licenses/README;md5=2ca5f2c35c8cc335f0a19756634782f1"

GIT_URL = "git://github.com/phytec/u-boot-phytec-ti.git;protocol=https"
SRC_URI = "${GIT_URL};branch=${BRANCH}"

FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

SRC_URI:append:am62lxx-phyflex-libra-rdk-2 = " \
    file://0001-WORKAROUND-board-phytec-am62lx-phyflex-fpsc-g-Make-U.patch \
"

SRCREV = "12bb721babaf540fde2563117512b16fc2e90cd2"

COMPATIBLE_MACHINE = "^("
COMPATIBLE_MACHINE .=  "am62lx-phyflex-libra-rdk"
COMPATIBLE_MACHINE .= "|am62px-phyflex-libra-rdk"
COMPATIBLE_MACHINE .= "|phyboard-izar"
COMPATIBLE_MACHINE .= "|phyboard-lynx"
COMPATIBLE_MACHINE .= "|phyboard-rigel"
COMPATIBLE_MACHINE .= ")$"
