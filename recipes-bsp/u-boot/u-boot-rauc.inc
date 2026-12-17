FILESEXTRAPATHS:prepend := "${THISDIR}/features:"

inherit sed-safely

SRC_URI:append:mx8m-nxp-bsp:update = " \
    file://default-env.cfg \
"

set_doraucboot_1 () {
    bbnote "Setting \"doraucboot\" to \"1\""
    sed_safely "s/\(doraucboot=\)[01]/\11/" include/env/phytec/rauc.env
}

do_configure:prepend:update () {
    set_doraucboot_1
}

do_configure:prepend:mx8m-nxp-bsp:update () {
    set_dofitboot_1
    set_dolegacyboot_1
    set_image_to_fitimage
}
