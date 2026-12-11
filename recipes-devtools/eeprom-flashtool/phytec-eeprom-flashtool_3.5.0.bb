DESCRIPTION = "This tool is intended for reading from and writing to PHYTEC SOM EEPROM chips. \
Use of this tool requires a properly-formatted configuration file for each \
target PHYTEC platform (PCM-057.yml for PCM-057 boards, for example). \
By default, this tool looks for configuration files in a 'configs' subdirectory \
to where the script is currently located."
HOMEPAGE = "https://github.com/phytec/phytec-eeprom-flashtool"
SECTION = "devel"

LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://LICENSES/MIT.txt;md5=ede6d9fea2f6d2294e59ecf33247dcc1"

SRC_URI = "git://github.com/phytec/${BPN}.git;protocol=https;branch=main"
SRCREV = "da9a6bad5c166a7b89cb0977e087beaff18639e4"

S = "${WORKDIR}/git"

inherit python_setuptools_build_meta

DEPENDS += "python3-pip-native python3-build-native python3-wheel-native"

FILES:${PN} += "${libdir}/python*/site-packages/*"

RDEPENDS:${PN} = "python3-pyyaml python3-crc8"
