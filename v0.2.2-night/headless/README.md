# ZARYA headless · 0.2.2-night

Sensor без дисплея; AHT20 и опциональный BMP280, первичный запуск через USB Serial.

Headless Sensor, AHT20 and optional BMP280, USB Serial onboarding.

**Только ручная тестовая USB Serial прошивка, не OTA, не stable.** Hardware tests pending. [Схема / wiring](../../docs/headless/README.md).

- [Полный комплект первой прошивки / first-flash ZIP](ZARYA_headless_FIRST_FLASH.zip) — четыре файла, SHA-256 и план адресов.
- [Application BIN](ZARYA_0.2.2-night_headless_application.bin) — 1092464 bytes, SHA-256 `2dd4eae97e499ec14b19f6a9b43655936d935b9488d5f6088ab5242a97989aa6`. Не полный образ.
- [Комплект точной перелинковки / exact relink](ZARYA_headless_Exact_Relink.zip). [Corresponding third-party sources and licenses](../ZARYA_Third_Party_Source.zip).

## USB Serial setup / установка
Проверьте ESP32-C3 4 MB, DIO, конкретный COM и GPIO. Сохраните локально резервную копию Flash перед любыми изменениями, не передавайте дамп. Не включать Erase all. Отдельные смещения: 0x0 bootloader.bin, 0x8000 partitions.bin, 0xE000 boot_app0.bin, 0x10000 application.bin. Это не merged image. Сохранение настроек не гарантировано при изменении разделов/OTA. Не смешивать профили и не прошивать плату с неподтверждённой распиновкой.

Check chip, COM and wiring, make a local backup before flashing, do not erase all. Select the four files and offsets above. Existing settings may not survive, especially if partition layout differs. Do not cross-flash profiles. Never expose the HTTP panel to the Internet. On-device tests are required.

CI exact rebuild/relink SHA matches original application; software tests and target build passed. Physical displays, sensors, Wi-Fi and MQTT have not been physically verified. Modification and reverse engineering to debug modifications of LGPL components permitted; third-party terms remain independent from original application material.
