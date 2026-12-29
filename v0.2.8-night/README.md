# ZARYA 0.2.8-night · минимальная панель Sensor

**Ручная экспериментальная night, не stable. OTA отключено.** Все 5 целевых компиляций, host tests, реальные Chromium (mobile/desktop, локальные HTTP fixtures), независимая компиляция и точная перелинковка с совпадением SHA-256 прошли. Физические Wi-Fi/MQTT/TLS/NVS, измерения, дисплеи и облачные сервисы пока не проверены.

## Sensor (без дисплея)
- Белая страница без графиков, погодного экрана, дисплейных настроек и меню.
- Wi-Fi: статус, IP, поиск 2,4 ГГц/ручной SSID, пароль и отдельная кнопка подключения. Результат с проверкой NVS, восстановление прежней сети при сбое.
- MQTT: статус, брокер, TLS-порт, учётные данные, публичный доверенный CA. Топики и интервал в свёрнутом блоке; единицы давления и LWT сохранены. Автоподстановка скрытых прежних паролей отсутствует, настройки не сбрасываются. Другие роли только просматривают статусы; личный доступ можно изменить.
- «Обновление прошивки» открывает текущую версию, инструкцию USB и ссылку на публичный GitHub. Это не OTA: скачайте профиль headless, сверяйте SHA-256 и FLASH_PLAN.json. Установка прошивки в браузере не поддерживается.

См. [полную инструкцию Sensor](../docs/headless/README.md). Функции экранных вариантов не изменились относительно [0.2.7-night](../v0.2.7-night/README.md): внешний MQTT-источник, выключатель дисплея, hPa/mmHg и всё прежнее поведение сохранены. Другие команды не добавлены.

| Профиль | Комплект USB | Инструкция |
|---|---|---|
| Круглый GC9A01 | [ZIP](gc9a01/ZARYA_gc9a01_0.2.8-night_FIRST_FLASH.zip) | [README](gc9a01/README.md) |
| OLED SSD1306 GPIO0/1 | [ZIP](ssd1306/ZARYA_ssd1306_0.2.8-night_FIRST_FLASH.zip) | [README](ssd1306/README.md) |
| Sensor | [ZIP](headless/ZARYA_headless_0.2.8-night_FIRST_FLASH.zip) | [README](headless/README.md) |
| Waveshare S3 | [ZIP](waveshare-s3/ZARYA_waveshare-s3_0.2.8-night_FIRST_FLASH.zip) | [README](waveshare-s3/README.md) |


[SHA256SUMS](SHA256SUMS.txt) · [Соответствующие сторонние исходники и лицензии](../v0.2.2-night/ZARYA_Third_Party_Source.zip): все 1178 файлов каждого CI-архива совпали побайтно с публичным архивом (в нём также содержится ESP-MQTT LICENSE). Точные relink-комплекты находятся в каждом каталоге. Устройство проверить по чипу, COM, GPIO и размеру flash. Резервная копия локально; не erase-all. Стандартный OLED — GPIO0/1, не GPIO5/4; S3 — non-touch SKU26541. Не смешивать профили. Новое устройство: уникальный AP KEY, USB pairing у headless, чистая конфигурация только через `zarya / ZaryaSetup` с обязательной сменой. Ранее настроенное устройство сохраняет действующий доступ при сохранении совместимой NVS.

## English
Experimental manual USB release, no OTA or stable release. The headless Sensor has a separate plain white Wi-Fi and MQTT configuration page, no weather/dashboard graphics. Wi-Fi scan/manual SSID and status, MQTT TLS broker/credentials/CA, optional collapsed topics and interval/pressure/LWT settings, secure existing access. Update button shows manual USB instructions and GitHub link; no installation from browser. Display-profile functionality unchanged from 0.2.7-night. Independent builds and exact relink match all five application SHA-256 values; all public hardware profiles tested via compilation and browser fixtures only, physical verification pending. Use the exact matching profile, verify COM, chip, flash size and four-file manifest; back up locally, never erase all. Corresponding sources and licenses linked above; modification and reverse engineering to debug modified LGPL components are permitted.
