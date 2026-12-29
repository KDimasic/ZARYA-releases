# ZARYA 0.2.6-night · диагностика Wi-Fi и веб-действий

**Ручная диагностическая night-сборка, не stable.** Подтверждены программные тесты, пять целевых компиляций, точная перелинковка; реальное устранение проблем на физическом ESP ещё не подтверждено. OTA отключено.

- Wi-Fi scan: driver/core counts, raw status, видимые/скрытые/отфильтрованные записи, канал, повтор passive после empty/error.
- STA подключение: отдельный статус выполнения; новый профиль сохраняется только после свежего GOT_IP + точного SSID + NVS readback; при сбое прежняя сеть сохраняется и восстанавливается. Диагностика WL status/SDK error/disconnect reason. USB Serial 115200: `wifi-diag` без SSID/BSSID/паролей.
- Пользователи: подтверждение записи, обновление списка и видимые ошибки. Выход в отдельной нижней области, с подтверждением.
- Заводская персонализация 0.2.5 и существующие аккаунты сохранены, без ослабления CSRF/локального доступа.

Программа испытана в настоящем Chromium 390×844 и 1280×900 с синтетическими API ответами. Исходная 0.2.4 при успешном mock backend тоже отправляет все три POST с нужными полями, Origin и CSRF; общего JS-дефекта не воспроизвели. Новая страница прошла проверки scan/scan error, Wi-Fi request и rollback status, добавление/отказ пользователя и logout. Это не радиотест и не проверка реальной NVS.

| Профиль | Комплект USB | Инструкция |
|---|---|---|
| GC9A01 | [ZIP](gc9a01/ZARYA_gc9a01_0.2.6-night_FIRST_FLASH.zip) | [README](gc9a01/README.md) |
| SSD1306 OLED | [ZIP](ssd1306/ZARYA_ssd1306_0.2.6-night_FIRST_FLASH.zip) | [README](ssd1306/README.md) |
| Sensor | [ZIP](headless/ZARYA_headless_0.2.6-night_FIRST_FLASH.zip) | [README](headless/README.md) |
| Waveshare S3 | [ZIP](waveshare-s3/ZARYA_waveshare-s3_0.2.6-night_FIRST_FLASH.zip) | [README](waveshare-s3/README.md) |

Стандартный OLED — SDA GPIO0/SCL GPIO1, не GPIO5/4. S3 — только интегрированный non-touch SKU26541. Проверить COM/чип/flash и проводку, резервная копия локально, не erase-all. 4 BIN: 0x0, 0x8000, 0xE000, 0x10000. [SHA256SUMS](SHA256SUMS.txt) · [Сторонние исходники и лицензии](../v0.2.2-night/ZARYA_Third_Party_Source.zip) (1178 файлов сравнены побайтно; точная перелинковка).

**English:** diagnostic manual-only release, not stable. Added scan driver/core counters and passive retry, serialized STA connectivity with actual GOT_IP/SSID and NVS confirmation, explicit rollback/error status, account-list confirmation, separate lower logout. Existing commissioning and authentication retained. Real Chromium regression passed using mocked HTTP APIs, all target builds and exact relink matched. Hardware radio, actual NVS and device behavior still need physical verification. OTA disabled.
