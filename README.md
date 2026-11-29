# SONIWIYU Recovery

SONIWIYU-branded TeamWin Recovery Project for:
- `land`: Xiaomi Redmi 3S / 3X (MSM8937)
- `rolex`: Xiaomi Redmi 4A (MSM8917)

## Source and porting strategy

- Recovery framework: TeamWin AOSP manifest branch `twrp-14.1`.
- Unified Qualcomm device tree: `TeamWin/android_device_xiaomi_mi8937`, currently available on `android-12.1`.
- Common tree: `TeamWin/android_device_xiaomi_mithorium-common`, currently available on `android-12.1`.
- Kernel source/prebuilt project: TeamWin `android_device_xiaomi_kernel-mithorium`.

The two device-tree repositories do not currently publish an `android-14.1`
branch. This project therefore uses their Android 12.1 revisions as a porting
baseline against the TWRP 14.1 framework. This is an intentional cross-branch
port, not a claim that the old trees are already compatible. Build errors and
runtime incompatibilities must be resolved in project-owned patches and
verified separately.

## SONIWIYU identity and interface

The recovery keeps TWRP's recovery functions and adds SONIWIYU branding:
dark interface, teal accent, SONIWIYU logo/name, and a two-column home layout.
Theme assets and XML are maintained in this repository and integrated into
the recovery build.

## Planned outputs

- `SONIWIYU-Recovery-mi8937.img`: unified recovery image for land/rolex.
- `SONIWIYU-Recovery-Flashable.zip`: project-owned recovery ZIP installer;
  it does not use AnyKernel3 and writes only the recovery partition.

## Safety and status

This is a development port. A successful compile or ZIP integrity check does
not prove that touch, display, storage, backup/restore, encryption, ADB, or
partition mapping works. Do not flash on a daily-use device until both land
and rolex pass physical recovery boot and functional tests.
