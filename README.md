# Realme Narzo 70 (RMX3869) stock vendor payload for LineageOS 23

Vendor-only repository for RMX3869 / Realme project 23707. It packages the stock vendor and vendor_dlkm payloads extracted from the supplied Android 16 OTA RMX3869_11.F.66_2660_202611121724.

## Contents

- proprietary/vendor/: extracted stock vendor partition (7,445 regular files and 225 symlinks).
- proprietary/vendor_dlkm/: extracted stock vendor_dlkm payload (273 kernel modules and metadata).
- proprietary-files.txt: inventory of packaged vendor and vendor_dlkm entries.
- symlinks.txt: preserved vendor symlink targets.
- vendor.mk: copy rules for a device tree to inherit.
- Android.bp: Soong namespace declaration.

## Compatibility status

The blobs come from the matching RMX3869 project 23707 firmware. The stock vendor_dlkm modules declare 6.6.118-android15-8-o-gc7acaf38481a-4k; they cannot be used with the current 6.6.89 baseline kernel. This repository contains vendor payload only. The LOS 23 device configuration belongs in the separate narzo_70_device_tree repository. Kernel/module ABI reconciliation and a full LOS 23 build/test remain outstanding.
