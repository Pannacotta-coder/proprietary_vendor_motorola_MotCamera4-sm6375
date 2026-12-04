# proprietary_vendor_motorola_MotCamera4-sm6375

Mirror de los **makefiles y metadata** del árbol multi-dispositivo **Moto Camera 4** que usa
la build de LineageOS 24.0 del moto g85 5G (`malmo`).

`device/motorola/malmo/device.mk` hereda `vendor/motorola/MotCamera4-sm6375/motcamera4.mk`,
y `malmo.mk` desactiva el paquete `MotCamera4-malmo` (el teléfono lleva Moto Camera 5), así
que la build **no necesita los APK**: este repo (≈260 KB) es suficiente.

Los APK de los 15 dispositivos (~3 GB, ficheros de 180-280 MB) **no se publican aquí** porque
GitHub rechaza ficheros >100 MB. Están en el repo original:

- Upstream (árbol completo con APK e historial):
  https://gitlab.com/Deivid21/proprietary_vendor_motorola_MotCamera4-sm6375 (rama `android-17`)

Si quieres el árbol completo, clónalo desde GitLab o copia los APK desde allí.
