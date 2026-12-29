# ZARYA 0.2.4-night — Waveshare S3

**Ручная экспериментальная версия, не stable. OTA отключено. Физических испытаний нет.**

Только Waveshare ESP32-S3-LCD-1.28 SKU26541 без Touch, 16 MiB flash, DIO 80 MHz, UART0 CH343P. Встроенный экран CLK10, MOSI11, DC8, CS9, RST12, BL40. H2 SDA6/SCL7, 3.3 В, сверить конкретный разъём и подтяжки. Не применять на C3 или Touch/B вариантах.

Integrated ESP32-S3-LCD-1.28 SKU26541 only (non-touch, not B), 16 MiB flash, DIO 80 MHz, UART0 CH343P, GPIO40 BL. H2 SDA GPIO6/SCL GPIO7, 3.3V; confirm connector and pullups. Not for C3 or other S3 boards.

- [Полный USB-комплект / first-flash ZIP](ZARYA_waveshare-s3_FIRST_FLASH.zip) — четыре отдельных BIN, адреса, SHA-256, инструкция.
- [Application BIN](ZARYA_0.2.4-night_waveshare-s3_application.bin), 1077296 bytes, SHA-256 `d412942a4172d4d445dbee0255dcc0d7fa8e8cce1abc5c537b9c8a8d5354d3f8`; не полный образ.
- [Точная перелинковка / exact relink](ZARYA_waveshare-s3_Exact_Relink.zip) · [Соответствующие сторонние исходники и лицензии](../../v0.2.2-night/ZARYA_Third_Party_Source.zip).
- [Схема и подключение / wiring](../../docs/waveshare/README.md).

## Wi-Fi: новая функция / new feature

Настройки → Подключение Wi-Fi → Найти сети Wi-Fi. Показаны доступные 2,4 ГГц сети, RSSI и тип защиты, до 20 позиций. Выбор заполняет SSID, пароль вводится вручную, подключение только отдельной кнопкой. Скрытые сети — ручной SSID. Асинхронно, только по нажатию администратора, с ограничением частоты и временным хранением результатов. Краткие задержки связи во время сканирования общего радио возможны; аппаратная проверка впереди.

Settings → Wi-Fi → Find Wi-Fi networks. Select an SSID from the local 2.4 GHz list (signal and security), or type it manually. Enter password if needed; connect only on explicit submit. Admin-only, rate-limited asynchronous scan; real RF/network behavior not yet tested.

## Установка / installation

Проверить чип (ESP32-S3, 16 MiB), COM и реальную распиновку; резервная копия Flash только локально. Не включать erase-all, не смешивать профили. Адреса отдельных образов: `0x0 bootloader.bin`, `0x8000 partitions.bin`, `0xE000 boot_app0.bin`, `0x10000 application BIN`. Сохранение прежней конфигурации не гарантировано при смене разметки. Не выставлять HTTP в Интернет.

Verify chip, capacity, COM and wiring, create a local backup, do not erase all. Program the four images at the listed offsets. No OTA; no stable release. Actual sensors, Wi-Fi/MQTT, display, thermal tests remain pending.

Host and JavaScript tests, target compilation and exact original/relinked SHA-256 passed. Binary files and partition headers verified. Third-party source archive contents match the corresponding version byte-for-byte; libraries retain their own licenses. Modification and reverse engineering to debug modified LGPL components are permitted. Original application provided as relinkable object; no full original firmware source included.
