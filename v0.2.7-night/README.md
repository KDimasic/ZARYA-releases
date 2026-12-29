# ZARYA 0.2.7-night · MQTT, внешний источник и дисплей

**Ручной экспериментальный night. OTA отключено; не stable.** Все пять профилей скомпилированы, host и Chromium (desktop/mobile с mock HTTP API) тесты прошли; независимо перелинкованы с совпадением всех SHA-256. Физический MQTT, радио, NVS, датчики, экран, WQTT/Яндекс Дом этой версии не проверены. Существующие аккаунты и Wi-Fi не сбрасываются при сохранении совместимой NVS.

| Профиль | Комплект USB | Инструкция |
|---|---|---|
| Круглый GC9A01 | [ZIP](gc9a01/ZARYA_gc9a01_0.2.7-night_FIRST_FLASH.zip) | [README](gc9a01/README.md) |
| OLED SSD1306 | [ZIP](ssd1306/ZARYA_ssd1306_0.2.7-night_FIRST_FLASH.zip) | [README](ssd1306/README.md) |
| Sensor | [ZIP](headless/ZARYA_headless_0.2.7-night_FIRST_FLASH.zip) | [README](headless/README.md) |
| Waveshare S3 | [ZIP](waveshare-s3/ZARYA_waveshare-s3_0.2.7-night_FIRST_FLASH.zip) | [README](waveshare-s3/README.md) |

[SHA256SUMS](SHA256SUMS.txt) · [Соответствующие сторонние исходники/лицензии](../v0.2.2-night/ZARYA_Third_Party_Source.zip): 1178 файлов CI побайтно совпали с ранее опубликованным архивом (он дополнительно содержит ESP-MQTT LICENSE). Точная перелинковка для каждого профиля в его каталоге. Стандартный SSD1306 = GPIO0/1, **не GPIO5/4**. S3 = non-touch SKU26541. Подтвердить COM, чип и размер Flash, сохранить резервную копию локально, не erase-all.

## Погода / внешний источник

Настройки → MQTT: TLS-брокер с проверкой CA/имени, SNTP, отдельные credentials; ACL точные разрешённые темы. Погода → «Интернет» (Open-Meteo), «Внешняя метеостанция (MQTT)» либо выключено. Внешние значения — три различных точных topic names, например `station/out/temperature`, `station/out/humidity`, `station/out/pressure`. Payload числа без текста/единиц/JSON-объекта/пробелов: T °C −80…85, RH % 0…100, давление Pa 30000…120000 или hPa 300…1200 (единица входа настраивается). Время свежести 60…3600 с (180 по умолчанию); публиковать чаще. Отсчёт от локального получения, а не гарантированного времени измерения. Только свежие live non-retained сообщения после SUBACK; retained/duplicates игнорируются, после reconnect — ожидание новых показаний. При отказе/просрочке — прочерк/null, статус ожидания/частичных/устаревших значений; никакого интернет fallback, выдуманных условий погоды, фаз и восхода/заката. Наружные числовые исходящие темы по умолчанию выключены, прежние имена сохранены; отдельный opt-in только для Internet. В режиме внешней станции не перепубликуются её значения (включая JSON state). Комнатные T/RH/P продолжают работать отдельно. Не допускать совпадений подписок с исходящими темами.

## Экран через WQTT / Алису

Только экранные профили. Настройки → Дисплей и единицы → управление «Внешнее MQTT»; exact command `home/zarya/display/set`, separate state `home/zarya/display/state`. WQTT [официальная документация API](https://www.wqtt.ru/doc/api/) описывает topic_cmd/topic_state и cmd_on/cmd_off. Настроить выключатель с cmd_on=1, cmd_off=0, **retain_flag=false**; state 1/0 retained отражает фактическое программное состояние (не гарантия online, LWT рекомендуется). После связки с Яндекс Домом создать сценарии по времени для этого выключателя. Проверить сначала на отдельном приборе: аккаунт/облако не проверены. Команда только строгий whitelist 0/1, ON/OFF, true/false (допустимые регистры); никаких других команд. Retained replay и duplicates игнорируются. После boot/reconnect/потери брокера — экран включается, ожидает live command. QR/ошибка/ручное wake приоритетны; локальное расписание сохранено, но в MQTT-режиме не применяется. OLED выключает пиксели; GC9A01 с фиксированной BL лишь blank image; S3 существующий BL; headless без режима. ACL устройству только чтение exact incoming/command, запись собственных outgoing/state/LWT; источнику — запись своих 3 measurements, WQTT — чтение state/запись display command. Не раскрывать пароли; HTTP только локально.

## Единица исходящего числового давления

Настройки → MQTT: hPa (по умолчанию) или mmHg (мм рт. ст.). Коэффициент из hPa 0.750061683; 978 hPa → 733.56 mmHg; недоступное — null. При смене подтвердить настройки приёмника; например, в WQTT mmHg и multiplier=1, удалить прежний множитель. Рекомендуется имя `.../pressure_mmhg`, кнопка default topics показывает соответствующие суффиксы; произвольные полные имена можно сохранить вручную. Активный `_hpa` topic не принимается для mmHg. JSON state `surface_pressure_hpa` всегда hPa, вход Pa/hPa и LCD/web независимы. Room numeric и optional Internet/outdoor numeric используют выбранную единицу.

## English

Experimental manual release, not stable; four public profiles only and OTA disabled. Actual Chromium mobile/desktop HTTP fixture tests, five target compiles, host fake broker event/ack fixtures and independently byte-matching relink passed. New hardware behavior, actual TLS/ACL, WQTT/Yandex cloud and schedules remain unverified.

- Weather source: Internet/Open-Meteo, external station/MQTT or Off. Exact distinct input topics T °C, RH %, P selected Pa/hPa with bounded ranges, live non-retained data, receipt-based freshness (60–3600 seconds), explicit unavailable state, no fabricated weather or internet fallback. Reconnect requires new values. Outdoor outgoing metrics disabled by default; optional Internet-only publication never echoes external data. Indoor publishing preserved.
- Display MQTT opt-in for display profiles only. Exact set and separate retained state topic, non-retained live 1/0 (also strict allowed ON/OFF and true/false variants); reconnect/boot fail-on; actual logical state feedback, local schedule saved but inactive in remote mode; QR/error/manual wake override. OLED pixels off, fixed-backlight GC9A01 blank image only, S3 existing BL. Configure WQTT switch with cmd_on=1/cmd_off=0/retain_flag=false, then create Yandex Home time schedules; not cloud-verified. Use TLS and exact least-privilege topic ACL, no wildcard or other remote commands.
- Explicit outgoing numeric pressure hPa default or mmHg (factor 0.750061683, 978 hPa → 733.56 mmHg), receiver unit confirmation and explicit suffix recommended. WQTT multiplier 1; JSON state remains hPa; input and LCD/web units separate. Null remains null.
- See per-profile first-flash ZIP and exact relink kit. Back up locally, verify target and flash layout, never erase all or mix profiles. Initial local-only commissioning and existing credentials remain unchanged with intact compatible NVS.
