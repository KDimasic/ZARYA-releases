# ZARYA 0.2.4-night — GC9A01

**Ручная экспериментальная версия, не stable. OTA отключено. Физических испытаний нет.**

ESP32-C3 Super Mini + GC9A01, AHT20/BMP280. I²C SDA GPIO0, SCL GPIO1. Экран SPI: SCK4, MOSI6, CS5, DC3, RST2. Внешний Waveshare LCD требует проверки BL.

ESP32-C3 Super Mini + round GC9A01, AHT20/BMP280. I²C SDA GPIO0, SCL GPIO1. SPI SCK4, MOSI6, CS5, DC3, RST2. Confirm BL if using external Waveshare module.

- [Полный USB-комплект / first-flash ZIP](ZARYA_gc9a01_FIRST_FLASH.zip) — четыре отдельных BIN, адреса, SHA-256, инструкция.
- [Application BIN](ZARYA_0.2.4-night_gc9a01_application.bin), 1157280 bytes, SHA-256 `bfab1efdf96ef6a5ab55afeb92f49eb3b1c0ee273cfe9d05d80fefcfe5194c2c`; не полный образ.
- [Точная перелинковка / exact relink](ZARYA_gc9a01_Exact_Relink.zip) · [Соответствующие сторонние исходники и лицензии](../../v0.2.2-night/ZARYA_Third_Party_Source.zip).
- [Схема и подключение / wiring](../../ASSEMBLY_RU_EN.pdf).

## Wi-Fi: новая функция / new feature

Настройки → Подключение Wi-Fi → Найти сети Wi-Fi. Показаны доступные 2,4 ГГц сети, RSSI и тип защиты, до 20 позиций. Выбор заполняет SSID, пароль вводится вручную, подключение только отдельной кнопкой. Скрытые сети — ручной SSID. Асинхронно, только по нажатию администратора, с ограничением частоты и временным хранением результатов. Краткие задержки связи во время сканирования общего радио возможны; аппаратная проверка впереди.

Settings → Wi-Fi → Find Wi-Fi networks. Select an SSID from the local 2.4 GHz list (signal and security), or type it manually. Enter password if needed; connect only on explicit submit. Admin-only, rate-limited asynchronous scan; real RF/network behavior not yet tested.

## Установка / installation

Проверить чип (ESP32-C3, 4 MiB), COM и реальную распиновку; резервная копия Flash только локально. Не включать erase-all, не смешивать профили. Адреса отдельных образов: `0x0 bootloader.bin`, `0x8000 partitions.bin`, `0xE000 boot_app0.bin`, `0x10000 application BIN`. Сохранение прежней конфигурации не гарантировано при смене разметки. Не выставлять HTTP в Интернет.

Verify chip, capacity, COM and wiring, create a local backup, do not erase all. Program the four images at the listed offsets. No OTA; no stable release. Actual sensors, Wi-Fi/MQTT, display, thermal tests remain pending.

Host and JavaScript tests, target compilation and exact original/relinked SHA-256 passed. Binary files and partition headers verified. Third-party source archive contents match the corresponding version byte-for-byte; libraries retain their own licenses. Modification and reverse engineering to debug modified LGPL components are permitted. Original application provided as relinkable object; no full original firmware source included.
