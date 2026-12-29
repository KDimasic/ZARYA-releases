# ZARYA 0.2.6-night — Sensor

**Ручная экспериментальная версия, не stable. OTA отключено. Диагностическая сборка; физическое устранение проблем сети и пользователей пока не подтверждено.**

ESP32-C3 без дисплея, AHT20 / BMP280 опционально, SDA GPIO0/SCL GPIO1; ключ через USB Serial pairing — [подключение / wiring](../../docs/headless/README.md).

- [Комплект первой USB-прошивки / first-flash ZIP](ZARYA_headless_0.2.6-night_FIRST_FLASH.zip) — четыре отдельных BIN, SHA-256, адреса, инструкция.
- [Application BIN](ZARYA_0.2.6-night_headless_application.bin), 1129376 bytes, SHA-256 `d6b09fe9f7bf67961644ebf2e6f50951eb49e9630be46b2364310dd3c2cb2c7e`; не полный образ.
- [Точный relink](ZARYA_headless_Exact_Relink.zip) · [Соответствующие сторонние исходники и лицензии / corresponding third-party sources](../../v0.2.2-night/ZARYA_Third_Party_Source.zip).

## Первый запуск / commissioning

Ранее настроенный прибор: прежние веб-учётки и индивидуальный Wi-Fi KEY сохраняются при сохранении NVS. Не сбрасывать Flash. Новая плата: подключиться к индивидуальному WPA AP ZARYA-xxxxxx по KEY/QR с физического экрана (Sensor: явная USB Serial 115200 команда `pairing`). На http://192.168.4.1 — заводской **веб-логин zarya / пароль ZaryaSetup** и сразу обязательный личный пароль 12–64 символа, не AP KEY. Пароль действует 5 минут только для персонализации по AP, не является паролем Wi-Fi или обычной сессией. После сохранения — перезапуск и вход с новым паролем. STA/MQTT/обычный веб-доступ до персонализации выключены. Не передавать KEY/пароли в логах. Wi-Fi scan доступен после входа.

Existing device: keep existing login and individual AP KEY; never erase NVS. Factory-new device: join its individual WPA AP, use physical display/USB KEY; initial web login `zarya / ZaryaSetup` only to set a new strong personal password (12–64 characters; at least 3 classes). Not a Wi-Fi password. AP-only, 5-minute window, mandatory change before ordinary access. Existing credentials preserved on update with intact NVS. Real hardware testing pending.

## Установка / installation

Перед записью проверить чип (ESP32-C3 4 MiB), COM, фактическую распиновку. Сделать резервную копию Flash локально. Не включать erase-all. Отдельные образы и адреса: `0x0 bootloader.bin`, `0x8000 partitions.bin`, `0xE000 boot_app0.bin`, `0x10000 application BIN`. При изменении разметки сохранение прежних параметров не гарантируется. Не смешивать профили. Never expose HTTP to the Internet.

Host C++/Python/JS tests, target compilation and exact original/relink SHA-256 passed. Image headers and partition layout verified; physical display, sensors, radio, network, first-boot and recovery behavior remain unverified. Third-party licenses retained, modification and reverse engineering to debug modified LGPL components permitted. Original application supplied as relinkable objects only.

## Диагностика 0.2.6 / diagnostics

Поиск теперь различает driver/core count, status/error, показывает канал и повторяет passive scan при empty/error. Подключение: HTTP-запрос не считается сохранённым до нового GOT_IP/проверенного SSID и NVS readback; прежний профиль восстанавливается при отказе. В настройках выводятся статус операции, WL status, SDK error и disconnect reason. USB Serial 115200 команда `wifi-diag` выдаёт диагностический JSON без секретов. Если пустой поиск — убедиться в 2,4 ГГц и WPA2 Personal, совместимом канале, не менять региональное ограничение ESP. Добавление пользователя подтверждается текущим списком, ошибки отображаются около формы. Выход перенесён в нижнюю зону с подтверждением.

Existing 0.2.5 commissioning/authentication preserved. Automated Chromium (mobile and desktop) with synthetic HTTP endpoints passed; earlier page did submit all three requests correctly with a mocked successful backend, so no single shared JS failure was established. Hardware RF/security/NVS failure behavior is still unverified. This is a diagnostic release, not a verified physical fix.
