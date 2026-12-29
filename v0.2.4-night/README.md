# ZARYA 0.2.4-night · Wi-Fi discovery

**Ручная тестовая версия, не stable.** Программные проверки, сборка и точная перелинковка прошли для всех четырёх публичных профилей. Аппаратные испытания ещё предстоят. OTA отключена, автоматических обновлений нет.

Главное изменение — поиск доступных Wi-Fi 2,4 ГГц из отдельного меню настроек: SSID, уровень сигнала и тип защиты, выбор сети без подключения, ручной ввод, обработка ошибки/пустого списка. Асинхронный поиск только по запросу авторизованного администратора; сохранённая сеть не меняется без отдельного подтверждения.

| Профиль / target | Скачать комплект / download | Подробности / details |
|---|---|---|
| GC9A01 | [ZIP](gc9a01/ZARYA_gc9a01_FIRST_FLASH.zip) | [README](gc9a01/README.md) |
| SSD1306 OLED | [ZIP](ssd1306/ZARYA_ssd1306_FIRST_FLASH.zip) | [README](ssd1306/README.md) |
| Sensor | [ZIP](headless/ZARYA_headless_FIRST_FLASH.zip) | [README](headless/README.md) |
| Waveshare S3 | [ZIP](waveshare-s3/ZARYA_waveshare-s3_FIRST_FLASH.zip) | [README](waveshare-s3/README.md) |

Стандартный OLED — только SDA GPIO0 / SCL GPIO1, не GPIO5/4. Waveshare S3 — только указанный интегрированный non-touch SKU26541. Сначала проверить чип, COM, фактическое питание и проводку. Сделать локальный резервный дамп при необходимости, не включать erase-all. Каждый ZIP содержит четыре BIN на смещениях 0x0 / 0x8000 / 0xE000 / 0x10000, план и контрольные суммы.

[SHA256SUMS.txt](SHA256SUMS.txt) · [Соответствующие сторонние исходники и лицензии / corresponding third-party sources](../v0.2.2-night/ZARYA_Third_Party_Source.zip) (проверено 1178 файлов побайтно; архив дополнительно содержит лицензию ESP-MQTT).

**English:** Manual test release; the new authenticated settings panel provides 2.4 GHz network discovery, RSSI/security, click-to-fill SSID and manual entry. No automatic reconnect caused by the scan itself, no OTA. Real radio behavior may have short delays and is unverified. Host tests and exact relink for every public target passed, image SHA-256 and partition layout checked. Hardware verification remains necessary. The relink kits allow modification and reverse engineering for debugging LGPL library modifications; third-party terms remain independent.
