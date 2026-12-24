# Realme Narzo 70 (RMX3869) LineageOS 23 proprietary vendor payload

This branch contains the complete proprietary partition payload extracted from the RMX3869 Android 15 firmware `RMX3869export_11_15.0.0.940EX01_2025110205230000.zip` (project 23707, product `k6877v1_64`, device `RE5C86L1`, security patch 2025-10-01).

## Contents

- `proprietary/vendor/`: stock vendor partition.
- `proprietary/vendor_dlkm/`: stock vendor_dlkm partition, 265 kernel modules plus metadata.
- `proprietary/odm/`: stock ODM partition.
- `proprietary/odm_dlkm/`: stock ODM DLKM metadata; this image contains no kernel modules.
- `proprietary/system_dlkm/`: stock system_dlkm partition.
- `proprietary-files.txt` and `symlinks.txt`: extracted payload inventories.
- `vendor.mk`: copy rules for the separate RMX3869 device tree.

## Kernel compatibility

The stock boot image kernel reports `6.6.82-android15-8-o-g125f9846e4d8-4k`, built with Android Clang 18 based on r510928. All 265 vendor_dlkm modules report that same vermagic. These blobs must be paired with a kernel and module build using the matching Android 15 6.6 GKI base and RMX3869 project configuration. They are not compatible with the separate F.66 6.6.118 blobs or the current 6.6.89 baseline as-is. Do not change vermagic to mask an ABI mismatch.

This is a proprietary blob payload branch, not a complete device bring-up. The device configuration and kernel source are maintained in their separate repositories.
