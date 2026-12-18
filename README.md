# TWRP Device Tree for Lenovo Tab M9 (TB310XU / TB310XU_EEA)

Device tree for building **Team Win Recovery Project (`twrp-12.1`)** for the **Lenovo Tab M9 (`TB310XU`)** (`MT8786V/CT` / `mt6768`, Recovery-as-Boot, 32 MiB `boot` partition).

## Features
- Boots TWRP and Android (`BOARD_USES_RECOVERY_AS_BOOT := true`, `first_stage_ramdisk`)
- `fastbootd` (`TW_INCLUDE_FASTBOOTD := true`)
- Metadata + FBE v2 decryption (Beanpod Keymaster 4.1 + `keystore2` + `teei_daemon`)
- Display & touchscreen (`800x1340`), brightness, battery & thermals
- Simultaneous ADB + MTP, ADB sideload (`update_engine_sideload`), MicroSD & USB OTG
- 5 languages: `en`, `fr`, `de`, `pl`, `ro`

## Building

Sync `minimal-manifest-twrp/platform_manifest_twrp_aosp` (`twrp-12.1`), place this tree at `device/lenovo/TB310XU`, then run:

```bash
source build/envsetup.sh
lunch twrp_TB310XU-eng
mka bootimage COMPRESSION_COMMAND="/usr/bin/gzip -9"
```

> **Note:** `COMPRESSION_COMMAND="/usr/bin/gzip -9"` is recommended so `out/target/product/TB310XU/boot.img` fits comfortably within the `32 MiB` (`33554432` bytes) `boot` partition with headroom for Magisk.

## Flashing

```bash
fastboot flash boot out/target/product/TB310XU/boot.img
```
