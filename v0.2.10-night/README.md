# ZARYA 0.2.10-night · значок вкладки браузера

**Ручная экспериментальная night, не stable. OTA отключено.** Все 5 целевых компиляций, host tests, реальные Chromium (mobile/desktop, локальные HTTP fixtures), независимая компиляция и точная перелинковка с совпадением SHA-256 прошли. Физические Wi-Fi/MQTT/TLS/NVS, измерения, дисплеи и облачные сервисы пока не проверены.

## Значок вкладки
- Оригинальный 16×16 SVG: восходящее янтарное солнце над зелёным горизонтом на тёмно-бирюзовом фоне.
- Встроен одинаково в основную веб-панель, Sensor, страницу входа, окно первичной настройки и истёкшее окно настройки. Без внешнего сетевого запроса, внешних ресурсов и новых HTTP API.
- Chromium декодировал 16×16 и проверил цвета при штатном CSP на всех пяти HTML-состояниях.
- Палитра и функции предыдущей [0.2.9-night](../v0.2.9-night/README.md) сохранены. Обновление ради значка необязательно.

![Оригинальный значок](favicon.svg)

| Профиль | Комплект USB | Инструкция |
|---|---|---|
| Круглый GC9A01 | [ZIP](gc9a01/ZARYA_gc9a01_0.2.10-night_FIRST_FLASH.zip) | [README](gc9a01/README.md) |
| OLED SSD1306 GPIO0/1 | [ZIP](ssd1306/ZARYA_ssd1306_0.2.10-night_FIRST_FLASH.zip) | [README](ssd1306/README.md) |
| Sensor | [ZIP](headless/ZARYA_headless_0.2.10-night_FIRST_FLASH.zip) | [README](headless/README.md) |
| Waveshare S3 | [ZIP](waveshare-s3/ZARYA_waveshare-s3_0.2.10-night_FIRST_FLASH.zip) | [README](waveshare-s3/README.md) |


[SHA256SUMS](SHA256SUMS.txt) · [Соответствующие сторонние исходники и лицензии](../v0.2.2-night/ZARYA_Third_Party_Source.zip): все 1178 файлов каждого CI-архива совпали побайтно с публичным архивом (в нём также содержится ESP-MQTT LICENSE). Точные relink-комплекты находятся в каждом каталоге. Устройство проверить по чипу, COM, GPIO и размеру flash. Резервная копия локально; не erase-all. Стандартный OLED — GPIO0/1, не GPIO5/4; S3 — non-touch SKU26541. Не смешивать профили. Новое устройство: уникальный AP KEY, USB pairing у headless, чистая конфигурация через физически доступную индивидуальную AP и выданные владельцу данные веб-входа с обязательной сменой. Ранее настроенное устройство сохраняет действующий доступ при сохранении совместимой NVS.

## English
Experimental manual USB release, no OTA or stable release. Self-contained original 16×16 SVG sunrise favicon on the dashboard, headless Sensor, login, first setup and expired setup HTML. No external requests or new API. Actual Chromium decoded the icon in all five pages with the original CSP. Device functionality and previous winter palette remain unchanged. Independent compile and exact relink match all five application SHA-256 values; physical hardware verification is pending. Use the exact matching profile, verify COM, chip, flash size and four-file manifest; back up locally, never erase all. Corresponding sources and licenses linked above; modification and reverse engineering to debug modified LGPL components are permitted.
