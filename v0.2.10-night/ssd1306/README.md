# ZARYA 0.2.10-night — OLED SSD1306

**Ручная экспериментальная прошивка, не stable. OTA выключено.** ESP32-C3 + SSD1306 128×64 I²C SDA GPIO0 / SCL GPIO1; **не GPIO5/4**. [Подключение](../../docs/oled/README.md).

- [Комплект USB / first flash ZIP](ZARYA_ssd1306_0.2.10-night_FIRST_FLASH.zip) — четыре BIN, SHA256, FLASH_PLAN.json, RU/EN инструкция.
- [Application BIN](ZARYA_0.2.10-night_ssd1306_application.bin) — 1181376 bytes, SHA-256 `7b3173dd2524967dd6033a008810c784f0f642d22fdf0cb9d6bd0954cfa35219`. Не полный образ.
- [Точный relink](ZARYA_ssd1306_Exact_Relink.zip) · [Сторонние исходники и лицензии](../../v0.2.2-night/ZARYA_Third_Party_Source.zip).
- [Изменения / Release changes & setup](../README.md).

0.2.10-night: Оригинальный встроенный SVG-значок вкладки восхода для всех веб-страниц, без внешнего запроса и новых API. Внешний вид диорамы 0.2.9-night и функции сохранены. / Self-contained original sunrise SVG favicon for all pages; no external request or new APIs. Weather artwork and device functionality unchanged.

Проверьте ESP, COM, распиновку и размер Flash (ESP32-C3, 4 MiB). Резервная копия локально, не erase-all. 4 отдельных BIN: bootloader 0x0, partitions 0x8000, boot_app0 0xE000, application 0x10000. При сохранении совместимой NVS сохраняются учётки; не смешивать профили. [Первый запуск](../../README.md#первое-включение-после-прошивки-025027-night). Не открывать HTTP панели в Интернет.

Manual USB flashing only; identify the exact module, chip, COM, pinout and flash size. Never erase all; keep local backup and compatible NVS. See FLASH_PLAN.json for file hashes and addresses. All five target builds, host tests, actual Chromium with HTTP mocks, and independent exact relink passed. Real hardware of this version, MQTT/TLS/ACL, WQTT/Yandex cloud and schedules, physical display and NVS remain unverified. Original application is supplied as relinkable objects with corresponding third-party source. Modification and reverse engineering to debug modified LGPL components are permitted.
