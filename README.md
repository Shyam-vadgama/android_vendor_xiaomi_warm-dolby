# Dolby Atmos (AOSP prebuilt module for Redmi A4 5G / POCO C75 5G / warm)

64-bit-only HIDL (`vendor.dolby.hardware.dms@2.0`) Dolby Atmos prebuilt stack adapted for Android 16 QPR2 (`libdlbdsservice.so` patched from `libstagefright_foundation-v33.so` to `libstagefright_foundation.so`).

## Included Components
- `libswdap.so`, `libswgamedap.so`, `libswvqe.so` (64-bit vendor `soundfx`)
- `vendor.dolby.hardware.dms@2.0-service` + `vendor.dolby.hardware.dms@2.0*.so` + `libdapparamstorage.so` + `libdlbdsservice.so`
- `DaxUI` (`com.dolby.daxappui`) & `daxService` (`com.dolby.daxservice`) + privapp permissions & sysconfig
- `dax-default.xml` + SELinux policies + HIDL framework compatibility matrix

## ROM Integration
Clone to `vendor/xiaomi/warm-dolby`:
1. In `device/xiaomi/warm/BoardConfig.mk`:
   ```makefile
   -include vendor/xiaomi/warm-dolby/BoardConfigDolby.mk
   ```
2. In `device/xiaomi/warm/device.mk`:
   ```makefile
   $(call inherit-product-if-exists, vendor/xiaomi/warm-dolby/dolby.mk)
   ```
3. Ensure `vendor/etc/audio/sku_pitti/audio_effects.xml` declares `dap` (`libswdap.so`), `gamedap` (`libswgamedap.so`), and `vqe` (`libswvqe.so`).
