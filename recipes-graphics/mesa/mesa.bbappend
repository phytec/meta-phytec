FILESEXTRAPATHS:prepend := "${THISDIR}/${BPN}:"

PACKAGE_ARCH:mx6-generic-bsp = "${MACHINE_SOCARCH}"

# use Etnaviv gallium driver for imxgpu3d machines
# gpu needs to be covered by MACHINE_SOCARCH
PACKAGECONFIG:append:imxgpu3d = " gallium etnaviv vc4"

# Upstream Imagination / Mesa / Zink stack on am62xx. This recipe is only
# built when the TI stack is deselected, otherwise mesa-pvr provides
# virtual/mesa (see conf/machine/include/mesa-pvr.inc).
PACKAGECONFIG:append:am62xx = " imagination gallium-llvm zink"
DEPENDS:append:am62xx = " virtual/libopencl1"
