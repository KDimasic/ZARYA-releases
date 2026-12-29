# ZARYA 0.2.9-night · палитра зимнего леса

**Ручная экспериментальная night, не stable. OTA отключено.** Все 5 целевых компиляций, host tests, реальные Chromium (mobile/desktop, локальные HTTP fixtures), независимая компиляция и точная перелинковка с совпадением SHA-256 прошли. Физические Wi-Fi/MQTT/TLS/NVS, измерения, дисплеи и облачные сервисы пока не проверены.

## Дневная диорама круглых дисплеев GC9A01 / Waveshare S3
- Поздняя осень и бесснежная зима: зелёно-коричневый задний лес, две маленькие ели, тёплая охра земли бесснежной зимы. Голые передние ветки сохранены.
- Снежная зима: немного зелени только в существующих пикселях заднего леса. Снег и его покрытие, маска неба, остальные времена года, ночные и нейтральные сцены неизменны.
- 1284 контрольные сцены совпали с 0.2.8-night побайтно; 156 целевых изменены. 72 снежных дневных варианта после обратной подстановки только цветов акцентных столбиков совпадают полностью.
- OLED и Sensor функционально без изменений, их обновление необязательно. Предыдущий [0.2.8-night](../v0.2.8-night/README.md) сохраняется.

![Сравнение реального пиксельного слоя: было/стало, синтетические сцены](ZARYA_0.2.9-night_Winter_palette_FINAL.png)

| Профиль | Комплект USB | Инструкция |
|---|---|---|
| Круглый GC9A01 | [ZIP](gc9a01/ZARYA_gc9a01_0.2.9-night_FIRST_FLASH.zip) | [README](gc9a01/README.md) |
| OLED SSD1306 GPIO0/1 | [ZIP](ssd1306/ZARYA_ssd1306_0.2.9-night_FIRST_FLASH.zip) | [README](ssd1306/README.md) |
| Sensor | [ZIP](headless/ZARYA_headless_0.2.9-night_FIRST_FLASH.zip) | [README](headless/README.md) |
| Waveshare S3 | [ZIP](waveshare-s3/ZARYA_waveshare-s3_0.2.9-night_FIRST_FLASH.zip) | [README](waveshare-s3/README.md) |


[SHA256SUMS](SHA256SUMS.txt) · [Соответствующие сторонние исходники и лицензии](../v0.2.2-night/ZARYA_Third_Party_Source.zip): все 1178 файлов каждого CI-архива совпали побайтно с публичным архивом (в нём также содержится ESP-MQTT LICENSE). Точные relink-комплекты находятся в каждом каталоге. Устройство проверить по чипу, COM, GPIO и размеру flash. Резервная копия локально; не erase-all. Стандартный OLED — GPIO0/1, не GPIO5/4; S3 — non-touch SKU26541. Не смешивать профили. Новое устройство: уникальный AP KEY, USB pairing у headless, чистая конфигурация только через `zarya / ZaryaSetup` с обязательной сменой. Ранее настроенное устройство сохраняет действующий доступ при сохранении совместимой NVS.

## English
Experimental manual USB release, no OTA or stable release. Daytime late autumn and snow-free winter color scene uses muted green-brown woodland with two small fir trees; snow-covered winter gets limited green accents in the existing forest. All night scenes, snow pixels, clouds, and season/time policy are unchanged. OLED and headless have no functional change. Independent builds and exact relink match all five application SHA-256 values; all public hardware profiles tested via compilation and browser fixtures only, physical verification pending. Use the exact matching profile, verify COM, chip, flash size and four-file manifest; back up locally, never erase all. Corresponding sources and licenses linked above; modification and reverse engineering to debug modified LGPL components are permitted.
