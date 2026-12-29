# ZARYA 0.2.7-night — Sensor

**Ручная экспериментальная прошивка, не stable. OTA выключено.** ESP32-C3 + AHT20, BMP280 опционально; [подключение](../../docs/headless/README.md). Без экрана и управления дисплеем; USB pairing.

- [Комплект USB / first flash ZIP](ZARYA_headless_0.2.7-night_FIRST_FLASH.zip) — четыре BIN, SHA256, FLASH_PLAN.json, RU/EN инструкция.
- [Application BIN](ZARYA_0.2.7-night_headless_application.bin) — 1151152 bytes, SHA-256 `bf160ba5b8f7f9556180cf1e5356e3bc7bd47c8494db3e8ba377c114cf8f40c1`. Не полный образ.
- [Точный relink](ZARYA_headless_Exact_Relink.zip) · [Сторонние исходники и лицензии](../../v0.2.2-night/ZARYA_Third_Party_Source.zip).
- [Новые MQTT настройки / New features & setup](../README.md).

Проверьте ESP, COM, распиновку и размер Flash (ESP32-C3, 4 MiB). Резервная копия локально, не erase-all. 4 отдельных BIN: bootloader 0x0, partitions 0x8000, boot_app0 0xE000, application 0x10000. При сохранении совместимой NVS сохраняются учётки; не смешивать профили. [Первый запуск](../../README.md#первое-включение-после-прошивки-025027-night). Не открывать HTTP панели в Интернет.

Manual USB flashing only; identify the exact module, chip, COM, pinout and flash size. Never erase all; keep local backup and compatible NVS. See FLASH_PLAN.json for file hashes and addresses. All five target builds, host tests, actual Chromium with HTTP mocks, and independent exact relink passed. Real hardware of this version, MQTT/TLS/ACL, WQTT/Yandex cloud and schedules, physical display and NVS remain unverified. Original application is supplied as relinkable objects with corresponding third-party source. Modification and reverse engineering to debug modified LGPL components are permitted.
