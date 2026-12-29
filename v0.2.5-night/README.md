# ZARYA 0.2.5-night · заводской веб-вход

**Ручная тестовая версия, не stable.** Все четыре публичных профиля прошли software tests, целевую сборку, точную перелинковку. Реальная аппаратная/сетевая проверка предстоит. OTA отключена.

- Новая плата: уникальный Wi-Fi AP KEY физически с экрана/USB, затем http://192.168.4.1 и **заводской веб-вход zarya / ZaryaSetup**.
- Веб-форма сразу требует новый личный пароль администратора (12–64 символа, три группы, не AP KEY); общий пароль не создаёт обычную сессию и не действует на LAN/STA.
- Доступ ограничен 5 минутами, локальным AP, Origin, CSRF и rate limit. До персонализации не запускаются STA, MQTT, обычный доступ и сетевой прогноз. NVS маркер защищает от неожиданного повторного открытия заводского входа. Существующие действующие аккаунты и AP KEY не сбрасываются при обновлении.
- Поиск Wi-Fi из 0.2.4-night сохранён. Подключение к новой сети только отдельной кнопкой.

| Профиль / target | Скачать комплект / download | Подробности |
|---|---|---|
| GC9A01 | [ZIP](gc9a01/ZARYA_gc9a01_0.2.5-night_FIRST_FLASH.zip) | [README](gc9a01/README.md) |
| SSD1306 OLED | [ZIP](ssd1306/ZARYA_ssd1306_0.2.5-night_FIRST_FLASH.zip) | [README](ssd1306/README.md) |
| Sensor | [ZIP](headless/ZARYA_headless_0.2.5-night_FIRST_FLASH.zip) | [README](headless/README.md) |
| Waveshare S3 | [ZIP](waveshare-s3/ZARYA_waveshare-s3_0.2.5-night_FIRST_FLASH.zip) | [README](waveshare-s3/README.md) |

Стандартный OLED = GPIO0/1, не GPIO5/4. S3 строго non-touch SKU26541. Проверить COM, чип, проводку, локальная резервная копия, не erase-all; 4 BIN на 0x0 / 0x8000 / 0xE000 / 0x10000. [SHA256SUMS](SHA256SUMS.txt). [Соответствующие сторонние исходники/лицензии](../v0.2.2-night/ZARYA_Third_Party_Source.zip): 1178 файлов проверены побайтно.

**English:** First-boot web login `zarya / ZaryaSetup` only on the individual WPA-protected local AP, five-minute window, mandatory personal password. No normal session with factory key, no LAN/STA or MQTT before completion. Existing device credentials preserved with intact NVS. Wi-Fi discovery retained. Manual-only experimental firmware, exact relink matched all public application SHA-256; hardware tests pending. Modification and reverse engineering to debug modified LGPL components permitted.
