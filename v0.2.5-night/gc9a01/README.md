# ZARYA 0.2.5-night — GC9A01

**Ручная экспериментальная версия, не stable. OTA отключено. Новая функция физически ещё не проверена.**

ESP32-C3 + GC9A01, I²C SDA GPIO0 SCL GPIO1; SPI SCK4/MOSI6/CS5/DC3/RST2 — [подключение / wiring](../../ASSEMBLY_RU_EN.pdf).

- [Комплект первой USB-прошивки / first-flash ZIP](ZARYA_gc9a01_0.2.5-night_FIRST_FLASH.zip) — четыре отдельных BIN, SHA-256, адреса, инструкция.
- [Application BIN](ZARYA_0.2.5-night_gc9a01_application.bin), 1167264 bytes, SHA-256 `4e4e1ce97e6a266f0fd4d40a66d40787d9c36420fc203d0e24af0db83b71ba79`; не полный образ.
- [Точный relink](ZARYA_gc9a01_Exact_Relink.zip) · [Соответствующие сторонние исходники и лицензии / corresponding third-party sources](../../v0.2.2-night/ZARYA_Third_Party_Source.zip).

## Первый запуск / commissioning

Ранее настроенный прибор: прежние веб-учётки и индивидуальный Wi-Fi KEY сохраняются при сохранении NVS. Не сбрасывать Flash. Новая плата: подключиться к индивидуальному WPA AP ZARYA-xxxxxx по KEY/QR с физического экрана (Sensor: явная USB Serial 115200 команда `pairing`). На http://192.168.4.1 — заводской **веб-логин zarya / пароль ZaryaSetup** и сразу обязательный личный пароль 12–64 символа, не AP KEY. Пароль действует 5 минут только для персонализации по AP, не является паролем Wi-Fi или обычной сессией. После сохранения — перезапуск и вход с новым паролем. STA/MQTT/обычный веб-доступ до персонализации выключены. Не передавать KEY/пароли в логах. Wi-Fi scan доступен после входа.

Existing device: keep existing login and individual AP KEY; never erase NVS. Factory-new device: join its individual WPA AP, use physical display/USB KEY; initial web login `zarya / ZaryaSetup` only to set a new strong personal password (12–64 characters; at least 3 classes). Not a Wi-Fi password. AP-only, 5-minute window, mandatory change before ordinary access. Existing credentials preserved on update with intact NVS. Real hardware testing pending.

## Установка / installation

Перед записью проверить чип (ESP32-C3 4 MiB), COM, фактическую распиновку. Сделать резервную копию Flash локально. Не включать erase-all. Отдельные образы и адреса: `0x0 bootloader.bin`, `0x8000 partitions.bin`, `0xE000 boot_app0.bin`, `0x10000 application BIN`. При изменении разметки сохранение прежних параметров не гарантируется. Не смешивать профили. Never expose HTTP to the Internet.

Host C++/Python/JS tests, target compilation and exact original/relink SHA-256 passed. Image headers and partition layout verified; physical display, sensors, radio, network, first-boot and recovery behavior remain unverified. Third-party licenses retained, modification and reverse engineering to debug modified LGPL components permitted. Original application supplied as relinkable objects only.
