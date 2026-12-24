# Realme Narzo 70 (RMX3869) vendor blobs for LineageOS 23

This repository contains stock vendor_dlkm files extracted from the user supplied RMX3869 Android 16 OTA (RMX3869_11.F.66_2660_202611121724, project 23707).

## Current contents

- proprietary/vendor_dlkm/lib/modules/*.ko: stock vendor kernel modules.
- proprietary/vendor_dlkm/etc/: stock vendor_dlkm metadata.
- proprietary-files.txt: inventory of the extracted module payload.
- vendor.mk: optional product copy rules for the vendor_dlkm payload.

## Compatibility

The extracted modules declare stock kernel release 6.6.118-android15-8-o-gc7acaf38481a-4k. They are not compatible with the available common source baseline 6.6.89-g175339dd429e. Do not include them in a boot test until the kernel release and ABI are reconciled. This is a proprietary blob package, not a complete device configuration: a separate device/realme/RMX3869 tree, matching kernel, DTB/DTBO integration, and remaining proprietary blobs are still needed for a complete LineageOS 23 build.
