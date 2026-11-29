# SONIWIYU Recovery

TWRP-based custom recovery project for Xiaomi:
- `land`: Redmi 3S / 3X
- `rolex`: Redmi 4A

The initial reference is the uploaded TWRP 3.7.1 Android 12.1 image for
Xiaomi MSM8917/MSM8937 (`mi8937`). The matching TeamWin device tree is
`TeamWin/android_device_xiaomi_mi8937` on `android-12.1`, with the
`mithorium-common` device tree and `kernel-mithorium/mi8937` prebuilt.

This project deliberately does **not** use AnyKernel3.

## Planned outputs

- `SONIWIYU-Recovery-mi8937.img`: recovery image for the unified land/rolex
  device tree.
- `SONIWIYU-Recovery-Flashable.zip`: standard recovery-flashable ZIP with a
  project-owned `update-binary`. It checks the device and writes only the
  recovery partition.

## Flash methods

1. TWRP/custom recovery: Install Image -> choose the `.img` -> Recovery.
2. TWRP/custom recovery: Install -> choose the `Flashable.zip`.

The ZIP installer fails closed unless it positively identifies land or rolex
and finds the expected recovery block device. It does not flash boot, vendor,
vbmeta, or other partitions.

## Build status

The repository is being initialized. No SONIWIYU-branded image or flashable ZIP
is considered ready until the source build, image structure, installer package,
and device checks pass. Physical boot and recovery tests are still required.
