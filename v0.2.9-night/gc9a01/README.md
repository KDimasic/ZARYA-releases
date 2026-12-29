# ZARYA 0.2.9-night — Круглый GC9A01

**Ручная экспериментальная прошивка, не stable. OTA выключено.** ESP32-C3 + GC9A01 SPI 240×240; [подключение](../../WIRING.svg). Фиксированный BL не отключается физически, только blank image.

- [Комплект USB / first flash ZIP](ZARYA_gc9a01_0.2.9-night_FIRST_FLASH.zip) — четыре BIN, SHA256, FLASH_PLAN.json, RU/EN инструкция.
- [Application BIN](ZARYA_0.2.9-night_gc9a01_application.bin) — 1211696 bytes, SHA-256 `74079d2b8fbf1cb9eb31996b4a16f52aa209311552f3040f306721937fa55634`. Не полный образ.
- [Точный relink](ZARYA_gc9a01_Exact_Relink.zip) · [Сторонние исходники и лицензии](../../v0.2.2-night/ZARYA_Third_Party_Source.zip).
- [Изменения / Release changes & setup](../README.md).

0.2.9-night: Дневная бесснежная диорама: зелёно-коричневый лес, две ели; снежный лес с небольшими зелёными акцентами. Ночные сцены без изменений. / Daylight snowless forest and subtle snowy forest colors; night unchanged.

Проверьте ESP, COM, распиновку и размер Flash (ESP32-C3, 4 MiB). Резервная копия локально, не erase-all. 4 отдельных BIN: bootloader 0x0, partitions 0x8000, boot_app0 0xE000, application 0x10000. При сохранении совместимой NVS сохраняются учётки; не смешивать профили. [Первый запуск](../../README.md#первое-включение-после-прошивки-025027-night). Не открывать HTTP панели в Интернет.

Manual USB flashing only; identify the exact module, chip, COM, pinout and flash size. Never erase all; keep local backup and compatible NVS. See FLASH_PLAN.json for file hashes and addresses. All five target builds, host tests, actual Chromium with HTTP mocks, and independent exact relink passed. Real hardware of this version, MQTT/TLS/ACL, WQTT/Yandex cloud and schedules, physical display and NVS remain unverified. Original application is supplied as relinkable objects with corresponding third-party source. Modification and reverse engineering to debug modified LGPL components are permitted.
