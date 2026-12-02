FILESEXTRAPATHS:prepend := "${THISDIR}/optee-os:"
SRC_URI:append:imx-generic-bsp = " \
    file://0001-core-imx-mx8mm_phyboard_polis-register-all-DDR-varia.patch \
"
