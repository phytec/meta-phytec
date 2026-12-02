FILESEXTRAPATHS:prepend := "${THISDIR}/${BPN}:"

VENDOR_INC = ""
VENDOR_INC:imx-generic-bsp = "tfa-phytec-imx.inc"
VENDOR_INC:ti-soc = "tfa-phytec-ti.inc"
require ${VENDOR_INC}
