# ZARYA Compact — варианты Waveshare / Waveshare options

Дополнение к существующим корпусам и прошивкам. Это лабораторные варианты; физическая посадка и точность датчиков не проверены. [Габаритные пробники](../../hardware/Compact_Waveshare_LAB). Цены изготовителя на момент поиска, без доставки.

## Вариант A · отдельный LCD + ESP32-C3
[Waveshare 1.28inch LCD Module](https://www.waveshare.com/1.28inch-LCD-Module.htm), $14.99; GC9A01, IPS 240×240, активная зона Ø32,4 мм, корпус модуля Ø37,5 мм, габарит 40,4×37,5 мм, PH2.0 8-pin. [Документация](https://www.waveshare.com/wiki/1.28inch_LCD_Module).

| LCD | ESP32-C3 |
|---|---|
| VCC | 3.3 В, источник с достаточным запасом тока |
| GND | GND |
| CLK | GPIO4 |
| DIN | GPIO6 |
| CS | GPIO5 |
| DC | GPIO3 |
| RST | GPIO2 |
| BL | отдельная цепь подсветки; проверить уровень и ток на экземпляре |

Обычная [GC9A01 сборка C3](../../v0.2.2-night/gc9a01) имеет ту же SPI распиновку. Не нужен новый BIN. Не подавать 5 В на логические контакты. BL не подключать вслепую непосредственно к GPIO: подтвердить схему и штатный режим подсветки. AHT20/BMP280 сохраняют SDA GPIO0, SCL GPIO1. Разъём и изгиб кабеля требуют измерения высоты перед окончательной печатью.

## Вариант B · интегрированный ESP32-S3-LCD-1.28 (SKU 26541)
[Waveshare ESP32-S3-LCD-1.28](https://www.waveshare.com/esp32-s3-lcd-1.28.htm), $15.99; без Touch и без корпуса B. ESP32-S3R2, 16 MiB flash, 2 MiB PSRAM, GC9A01A 240×240, встроенный USB-UART CH343P. К LCD провода не нужны. [Документация](https://docs.waveshare.com/ESP32-S3-LCD-1.28), [схема/чертёж](https://files.waveshare.com/wiki/ESP32-S3-LCD-1.28/Esp32-s3-lcd-.128-sch.pdf).

| Встроенный LCD | ESP32-S3 |
|---|---|
| CLK/MOSI | GPIO10/11 |
| DC/CS | GPIO8/9 |
| RST | GPIO12 |
| BL | GPIO40; active high |

Схема и актуальная таблица выводов подтверждают GPIO40; устаревшие указания GPIO2 не использовать. Датчики подключаются к H2: 3V3 (контакт 4), GND (1/2), SDA GPIO6 (5), SCL GPIO7 (7). Шина уже обслуживает QMI8658C; проверить фактический адрес IMU, суммарные подтяжки, только 3.3 В. AHT20 0x38, BMP280 0x76/0x77. Датчики отдельно от зоны нагрева. USB-C 5 В, не подавать второй источник одновременно; аккумулятор не предусмотрен в первом прототипе. UART0 115200 через CH343P, не native CDC.

Отдельный S3 профиль **0.2.3-night**: программные тесты и компиляция четырёх вариантов прошли; S3 flash 34%, RAM 21%. Подсветка управляется по расписанию GPIO40. [Тестовый BIN S3 и полный USB комплект](../../v0.2.3-night/waveshare-s3/README.md) опубликованы; точная перелинковка проверена. Прошивка ручная, OTA отключена. Не использовать C3 binary на S3 или Touch. 

Механика: PCB R18,25 мм, header pitch 1,27 мм, межрядное расстояние 27 мм, верхний участок USB 18,37×5,48 мм по чертежу. Толщина полного стека, высота компонентов, вилка USB, доступ к RESET/BOOT, антенна и свободная зона датчиков проверяются только на реальном модуле. Сначала пробник, не полная печать.

## English summary
Two optional compact configurations, not replacements. External Waveshare GC9A01 uses the existing ESP32-C3 SPI pin map; backlight wiring must be checked before powering. The integrated non-touch SKU26541 board has its own S3 profile and uses H2 GPIO6/7 for external climate sensors, sharing its bus with the IMU. The target compiled successfully and host regressions passed, but no real hardware has been tested. The [S3 manual test binary and relink kit](../../v0.2.3-night/waveshare-s3/README.md) are public; never install a C3 image on it. Check physical connector clearances with the fit coupons first.
