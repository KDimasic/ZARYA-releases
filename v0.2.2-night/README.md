# ZARYA 0.2.2-night · ручные тестовые прошивки

Программные проверки, целевая компиляция и точная перелинковка прошли для трёх вариантов. Физическая проверка ещё впереди; никакого OTA или автоматического обновления. **Не stable. Не смешивать профили.**

| Профиль / target | Скачать комплект / download | Подробности / details |
| --- | --- | --- |
| OLED SSD1306 — GPIO0/1 | [ZIP](ssd1306/ZARYA_ssd1306_FIRST_FLASH.zip) | [README](ssd1306/README.md) |
| GC9A01 | [ZIP](gc9a01/ZARYA_gc9a01_FIRST_FLASH.zip) | [README](gc9a01/README.md) |
| Sensor, без дисплея | [ZIP](headless/ZARYA_headless_FIRST_FLASH.zip) | [README](headless/README.md) |

Стандартный OLED **не подходит к старой разводке SDA GPIO5 / SCL GPIO4**. Сначала проверить реальные GPIO, питание, маркировку дисплея. На существующей плате сохранить локальный бэкап Flash; не применять полное стирание. Все ZIP содержат отдельные BIN на проверенных смещениях 0x0 / 0x8000 / 0xE000 / 0x10000, манифест и SHA-256.

Manual serial test release, not stable. Exact rebuilt/relinked images matched tested application SHA-256 for all profiles. On-device tests pending. Use only the wiring-specific build. [Shared third-party source and licenses](ZARYA_Third_Party_Source.zip). Per-target relink kits available in the profile folders; original application provided in object form. Modification and reverse engineering to debug modified LGPL components permitted.
