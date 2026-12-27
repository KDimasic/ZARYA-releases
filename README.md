# Заря / ZARYA
**Метеомонитор / Weather monitor**

Небольшой метеомонитор с круглым экраном: температура, влажность и давление в доме; пиксельная диорама наружной погоды с температурой, влажностью, давлением и местным временем. Солнце движется по широкой дуге, облака медленно плывут за передним планом.

**Статус: прототип в разработке. Публичных прошивок и релизов пока нет.**

![Примеры интерфейса на синтетических тестовых данных / Synthetic UI test fixtures](SCREEN_FIXTURES.png)

![Положение солнца в разные моменты дня / Solar trajectory test sample](SOLAR_ARC.png)

*Изображения — демонстрация интерфейса с вымышленными числами, не реальные показания устройства. / These images use synthetic test values, not actual device measurements.*

## Hardware
- ESP32-C3 Super Mini
- GC9A01
- BMP280 + AHT20

## Сборка и подключение / Assembly

![Схема подключения / Module wiring](WIRING.png)

**[Инструкция по сборке и подключению (PDF, RU/EN) / Assembly & wiring guide](ASSEMBLY_RU_EN.pdf)** · [SVG diagram](WIRING.svg)

Схема показывает логические GPIO, **не физический порядок контактов**. Перед подключением проверить конкретную плату и дисплей, питание и I²C pull-ups к 3,3 В. GPIO0/1 для I²C пока предварительные; BL подключать к 3,3 В только если это допускает модуль. Физические испытания и проверка посадки ещё впереди.

## Возможности / Features
- Реальные измерения в помещении; наружные данные — [Open-Meteo](https://open-meteo.com/), погодная модель, а не физический наружный датчик. Давление — surface pressure, не pressure MSL. Нет данных — прочерк; устарели — явная отметка.
- Локальная веб-панель с авторизацией, отдельным меню настроек и зеркалом дисплея.
- Опциональный исходящий MQTT по TLS; восемь индивидуально настраиваемых топиков (дом/улица T, RH, P, состояние JSON, доступность). Никаких входящих команд.
- Никаких автоматических исполнительных контуров или публичной прошивки на текущем этапе.

---

**ZARYA** is a compact indoor climate and outdoor weather monitor with a round display. It shows actual indoor sensor readings and model-based outdoor weather, including surface pressure, time and a moving pixel-art diorama. The local web dashboard supports authenticated settings and optional outbound MQTT over TLS, with individually configurable topics.

The wiring image and PDF guide use logical GPIO labels, not a verified physical pin arrangement. Confirm the actual board revision, voltage, I²C pull-ups and optional backlight connection before applying power.

**Prototype in development. No public firmware or release yet. Hardware testing remains pending.**
