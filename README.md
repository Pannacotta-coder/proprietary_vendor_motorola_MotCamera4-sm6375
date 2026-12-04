# proprietary_vendor_motorola_MotCamera4-sm6375

Mirror of the multi-device **Moto Camera 4** vendor tree used by the moto g85 5G
(`malmo`) LineageOS 24.0 build.

This repo carries the **makefiles and per-device metadata only** (≈260 KB): the tree is
inherited by `device/motorola/malmo/device.mk` through
`vendor/motorola/MotCamera4-sm6375/motcamera4.mk`, and `malmo.mk` disables the
`MotCamera4-malmo` package (the phone ships Moto Camera 5 instead), so the build never
needs the APKs.

The 15 per-device APKs (~3 GB, files of 180-280 MB that GitHub rejects) live in the
[`motcamera4-apks` release](https://github.com/Pannacotta-coder/proprietary_vendor_motorola_MotCamera4-sm6375/releases/tag/motcamera4-apks)
as two split parts. To get the *complete* upstream tree (needed only if you build for
another SM6375 device, or want to re-enable MotCamera4 on malmo):

```bash
./fetch-apks.sh
```

The script downloads `motcamera4-full.tar.part-aa/-ab`, verifies `SHA256SUMS.parts` and
extracts everything over this directory.

Upstream (full history): https://gitlab.com/Deivid21/proprietary_vendor_motorola_MotCamera4-sm6375
