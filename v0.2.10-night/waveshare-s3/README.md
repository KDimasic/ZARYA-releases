# ZARYA 0.2.10-night — Waveshare S3

**Ручная экспериментальная прошивка, не stable. OTA выключено.** ESP32-S3-LCD-1.28, non-touch SKU26541, 16 MiB flash. [Подключение](../../docs/waveshare/README.md). Используется существующий GPIO40 BL.

- [Комплект USB / first flash ZIP](ZARYA_waveshare-s3_0.2.10-night_FIRST_FLASH.zip) — четыре BIN, SHA256, FLASH_PLAN.json, RU/EN инструкция.
- [Application BIN](ZARYA_0.2.10-night_waveshare-s3_application.bin) — 1131376 bytes, SHA-256 `f842976d3b8c710e2128545720c873ba54aa5d98874eb50246113c7ca3729b23`. Не полный образ.
- [Точный relink](ZARYA_waveshare-s3_Exact_Relink.zip) · [Сторонние исходники и лицензии](../../v0.2.2-night/ZARYA_Third_Party_Source.zip).
- [Изменения / Release changes & setup](../README.md).

0.2.10-night: Оригинальный встроенный SVG-значок вкладки восхода для всех веб-страниц, без внешнего запроса и новых API. Внешний вид диорамы 0.2.9-night и функции сохранены. / Self-contained original sunrise SVG favicon for all pages; no external request or new APIs. Weather artwork and device functionality unchanged.

Проверьте ESP, COM, распиновку и размер Flash (ESP32-S3, 16 MiB). Резервная копия локально, не erase-all. 4 отдельных BIN: bootloader 0x0, partitions 0x8000, boot_app0 0xE000, application 0x10000. При сохранении совместимой NVS сохраняются учётки; не смешивать профили. [Первый запуск](../../README.md#первое-включение-после-прошивки-025027-night). Не открывать HTTP панели в Интернет.

Manual USB flashing only; identify the exact module, chip, COM, pinout and flash size. Never erase all; keep local backup and compatible NVS. See FLASH_PLAN.json for file hashes and addresses. All five target builds, host tests, actual Chromium with HTTP mocks, and independent exact relink passed. Real hardware of this version, MQTT/TLS/ACL, WQTT/Yandex cloud and schedules, physical display and NVS remain unverified. Original application is supplied as relinkable objects with corresponding third-party source. Modification and reverse engineering to debug modified LGPL components are permitted.
