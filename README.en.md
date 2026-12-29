# ZARYA
[Русский](README.md) · Indoor climate and weather monitor

![Concept visualization](docs/oled/ZARYA_INTERIOR_CONCEPT.jpg)

AI concept illustration, not a photograph of assembled devices.

**Status:** 0.2.4-night adds Wi-Fi discovery. All four public targets passed software tests, compilation and exact relink. Device-level tests are pending. [Manual test binaries and USB kits](v0.2.4-night/README.md). OTA is disabled; no automatic updates.

| Profile | Hardware | Features |
|---|---|---|
| GC9A01 | ESP32-C3, round SPI 240×240, AHT20/BMP280 | Color diorama, display schedule |
| OLED | ESP32-C3, SSD1306 I²C 128×64, AHT20/BMP280 | Landscape/portrait, carousel, weather icons |
| Sensor | ESP32-C3, AHT20, optional BMP280 | Headless, initial USB Serial setup |
| Waveshare S3 | SKU26541, ESP32-S3-LCD-1.28 | Integrated GC9A01A, separate S3 image |

[Round assembly PDF RU/EN](ASSEMBLY_RU_EN.pdf) · [Wiring](WIRING.svg) · [OLED guide (RU)](docs/oled/README.md) · [Sensor guide (RU)](docs/headless/README.md)

[Round-only V0.1 wall mount guide](hardware/V0.1_wall_mount/README.md) · [STL and coupons](hardware/V0.1_wall_mount/STL)
![Wall mount](hardware/V0.1_wall_mount/preview.jpg)

Test a coupon first, verify load, fit and airflow. Do not mount above people or equipment. CAD verification is not a strength guarantee.

![OLED render fixtures with synthetic values](docs/oled/OLED_FRAME_FIXTURES.png)

Indoor readings from sensors, outdoor weather from Open-Meteo (model data, not physical outdoor measurements). Headless pressure unavailable without BMP280. Local authenticated web dashboard and outbound-only MQTT TLS. Never expose the HTTP service to the Internet. Confirm actual module pinout, 3.3V power and I²C pull-ups. First flashing is only for a separately identified spare PCB and a manually verified COM port. No stable release or cross-profile flashing.

## Download 0.2.4-night

- [SSD1306 OLED standard GPIO0/1](v0.2.4-night/ssd1306/README.md), not legacy GPIO5/4.
- [GC9A01 round](v0.2.4-night/gc9a01/README.md).
- [Headless Sensor](v0.2.4-night/headless/README.md).
- [Waveshare S3](v0.2.4-night/waveshare-s3/README.md) non-touch SKU26541 only.

Admin Wi-Fi settings now show 2.4 GHz networks, signal and security. Choose SSID or enter manually; connecting requires separate explicit submission. Earlier [0.2.2-night](v0.2.2-night/README.md) remains available.

Manual serial kits only, no OTA. Back up locally and do not erase all; existing settings not guaranteed.

## Compact Waveshare CAD LAB

[Fit-gauge CAD notes (RU)](hardware/Compact_Waveshare_LAB/README_RU.md) · [ZIP](hardware/Compact_Waveshare_LAB/ZARYA_Compact_Waveshare_LAB.zip). Preliminary geometry only, not a finished mount or a firmware compatibility claim. Measure real modules and validate retention before full printing.

[Waveshare variant wiring and firmware status](docs/waveshare/README.md): external GC9A01 uses the current C3 build with backlight verification; the separate [S3 0.2.4-night profile](v0.2.4-night/waveshare-s3/README.md) is now available for manual serial testing with exact relink. No physical testing yet.
