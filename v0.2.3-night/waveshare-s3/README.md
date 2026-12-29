# ZARYA 0.2.3-night — Waveshare ESP32-S3-LCD-1.28

**Только интегрированный Waveshare SKU26541 без Touch. Не подходит ESP32-C3 или другой S3-плате.** Ручная экспериментальная версия; физические испытания не проводились, OTA отключена. Покупка и подключение платы не требуются для просмотра материалов.

- [Полный комплект USB-прошивки](ZARYA_waveshare-s3_FIRST_FLASH.zip) — четыре отдельных BIN, план адресов и SHA-256.
- [Application BIN](ZARYA_0.2.3-night_waveshare-s3_application.bin) — 1 071 696 байт, SHA-256 `766d776ecf1f0f5a1019b02c35a2a5ebfab46542d7ae12f46e400777d1b93095`, не полный образ.
- [Комплект точной перелинковки](ZARYA_waveshare-s3_Exact_Relink.zip) · [соответствующие сторонние исходники и лицензии](../../v0.2.2-night/ZARYA_Third_Party_Source.zip).
- [Распиновка и подключение](../../docs/waveshare/README.md) · [CAD-калибры](../../hardware/Compact_Waveshare_LAB/README_RU.md).

## Настройка / manual serial installation
ESP32-S3R2, Flash 16 MiB, DIO 80 MHz, PSRAM disabled. UART0 через CH343P, 115200. Программный профиль встроенного GC9A01A: CLK/MOSI GPIO10/11, DC/CS GPIO8/9, RST GPIO12, BL GPIO40 (active high), управление подсветкой по расписанию. Внешние AHT20/BMP280 к H2 SDA GPIO6 / SCL GPIO7, 3.3V: проверять реальный разъём, подтяжки и совместимость с IMU. Не подавать двойное питание.

Перед прошивкой проверить правильные COM и модуль, создать локальную резервную копию Flash (не передавать дамп). Не включать Erase all. Файлы на адресах 0x0 bootloader.bin, 0x8000 partitions.bin, 0xE000 boot_app0.bin, 0x10000 application BIN. Два app-слота 0x300000. Существующие настройки могут потеряться, особенно при другой разметке. Не смешивать C3 и S3. Не выставлять локальный HTTP наружу.

**English:** Manual serial nightly for integrated non-touch Waveshare ESP32-S3-LCD-1.28 (SKU26541), not ESP32-C3 or Touch. 16MB DIO 80 MHz, UART0 via CH343P, PSRAM disabled. Built-in display and GPIO40 backlight scheduling; H2 GPIO6/7 3.3V I²C sensors. Verify model/COM/wiring, backup flash locally, do not erase all. Four independent offset images above; no OTA. Host tests, target compilation and exact SHA-256 relink passed; physical display/sensor/network and thermal tests pending. Third-party licenses retained; modification and reverse engineering to debug LGPL-library modifications are permitted. Original application supplied as relinkable object only.
