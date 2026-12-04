#
# Copyright (C) 2026 Wind River Systems, Inc.
#
# Fail the build when the Boot_PDI does not fit in the OSPI flash.
# bootgen does not check this. The limit is SPI_IMAGE_SIZE from the AMD
# VEK385 machine conf (0x1000_0000 = 256 MiB); AMD defines no smaller
# boot partition for sdt-seg.
do_deploy:append:amd-versal2() {
    limit_str="${SPI_IMAGE_SIZE}"
    if [ -z "$limit_str" ]; then
        bbfatal "SPI_IMAGE_SIZE is not set, cannot check the Boot_PDI size"
    fi
    # "0x1000_0000" style values: strip the underscores
    # printf %d converts the hex value; bitbake cannot parse arithmetic expansion
    limit=$(printf '%d' "$(echo "$limit_str" | tr -d '_')")
    size=$(stat -c %s ${DEPLOYDIR}/${BOOTBIN_BASE_NAME}.bin)
    if [ "$size" -gt "$limit" ]; then
        bbfatal "Boot_PDI ${BOOTBIN_BASE_NAME}.bin is $size bytes, over the OSPI limit of $limit bytes ($limit_str)"
    fi
    bbnote "Boot_PDI size $size bytes is within the OSPI limit of $limit bytes"
}
