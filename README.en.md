# ZARYA
[Русский](README.md) · Indoor climate and weather monitor

![Concept visualization](docs/oled/ZARYA_INTERIOR_CONCEPT.jpg)

AI concept illustration, not a photograph of assembled devices.

**Status:** 0.2.10-night adds a self-contained [browser tab icon](v0.2.10-night/favicon.svg) to every web page without external resources. The 0.2.9-night diorama and device functions remain unchanged. Five builds, host/Chromium tests and independent exact relink passed. Physical verification pending. [Manual USB kits](v0.2.10-night/README.md). OTA disabled. Updating for the icon is optional.

| Profile | Hardware | Features |
|---|---|---|
| GC9A01 | ESP32-C3, round SPI 240×240, AHT20/BMP280 | Color diorama, display schedule |
| OLED | ESP32-C3, SSD1306 I²C 128×64, AHT20/BMP280 | Landscape/portrait, carousel, weather icons |
| Sensor | ESP32-C3, AHT20, optional BMP280 | Headless, plain Wi-Fi/MQTT panel, initial USB Serial setup |
| Waveshare S3 | SKU26541, ESP32-S3-LCD-1.28 | Integrated GC9A01A, separate S3 image |

## First boot after flashing (0.2.5–0.2.7-night)

These steps also apply to 0.2.8–0.2.10-night. Sensor exposes Wi-Fi/MQTT directly on the main page.

**Existing device:** use your previous web login/password and unique AP KEY; credentials are preserved with intact NVS. Do not erase Flash.

1. Join **ZARYA-xxxxxx** using its unique physical **KEY** / display QR. Headless: USB Serial 115200 LF, command `pairing`; do not save logs containing KEY.
2. Open **http://192.168.4.1** while connected to the device AP.
3. Factory-new only: use the initial web-login details provided to the owner. Choose a new personal admin password in the same form (12–64 characters, three classes, not AP KEY). Factory password is not a Wi-Fi key, only local AP commissioning, five-minute window. For expiry, physical reboot of an uncommissioned unit or USB pairing.
4. After restart login with your new password. Settings → Wi-Fi (Sensor: directly on page) → Find Wi-Fi networks → select 2.4 GHz network → enter its password → Connect. Scanning does not reconnect automatically.
5. Check actual readings, settings and MQTT if needed. Never expose local HTTP over the Internet.

Earlier [0.2.4-night](v0.2.4-night/README.md) still used individual KEY as first web password. The new policy applies to empty configuration only. New physical commissioning behavior is unverified.

## Wi-Fi diagnostics (0.2.6-night)

Wi-Fi shows explicit operation result, WL/SDK/reason and scan driver/core counts. Discovery retries passively on empty/error; connecting verifies new IP/SSID and persistence, retains previous profile on failure. USB Serial 115200: `wifi-diag` (no SSID/BSSID/secrets). Account list confirmation and separate lower logout. [Details](v0.2.6-night/README.md). Physical device testing required.

[Round assembly PDF RU/EN](ASSEMBLY_RU_EN.pdf) · [Wiring](WIRING.svg) · [OLED guide (RU)](docs/oled/README.md) · [Sensor guide (RU)](docs/headless/README.md)

[Round-only V0.1 wall mount guide](hardware/V0.1_wall_mount/README.md) · [STL and coupons](hardware/V0.1_wall_mount/STL)
![Wall mount](hardware/V0.1_wall_mount/preview.jpg)

Test a coupon first, verify load, fit and airflow. Do not mount above people or equipment. CAD verification is not a strength guarantee.

![OLED render fixtures with synthetic values](docs/oled/OLED_FRAME_FIXTURES.png)

Indoor readings from sensors; weather from Open-Meteo model data or explicitly selected external MQTT readings with freshness checks, no fabricated conditions. Headless pressure unavailable without BMP280. Local authenticated dashboard, MQTT TLS, opt-in external station inputs and display-only switch on display profiles; no arbitrary commands. Outgoing outdoor topics default off; Internet-only opt-in, outgoing numeric pressure hPa/mmHg; JSON state stays hPa. [Setup](v0.2.7-night/README.md). Never expose the HTTP service to the Internet. Confirm actual module pinout, 3.3V power and I²C pull-ups. First flashing is only for a separately identified spare PCB and a manually verified COM port. No stable release or cross-profile flashing.

## Download 0.2.10-night

- [SSD1306 OLED standard GPIO0/1](v0.2.10-night/ssd1306/README.md), not legacy GPIO5/4.
- [GC9A01 round](v0.2.10-night/gc9a01/README.md).
- [Headless Sensor](v0.2.10-night/headless/README.md).
- [Waveshare S3](v0.2.10-night/waveshare-s3/README.md) non-touch SKU26541 only.

Admin Wi-Fi settings now show 2.4 GHz networks, signal and security. Choose SSID or enter manually; connecting requires separate explicit submission. Earlier [0.2.9-night (diorama comparison)](v0.2.9-night/README.md), [0.2.8-night](v0.2.8-night/README.md), [0.2.7-night](v0.2.7-night/README.md), [0.2.6-night](v0.2.6-night/README.md) and [0.2.2-night](v0.2.2-night/README.md) remain available.

Manual serial kits only, no OTA. Back up locally and do not erase all; existing settings not guaranteed.

## OLED case V0.2-night

[Fit coupon STL](hardware/V0.2_OLED_case/coupon.stl) · [Complete CAD ZIP](hardware/V0.2_OLED_case/ZARYA_OLED_Case_V0.2-night.zip) · [Guide (RU)](hardware/V0.2_OLED_case/README_RU.md). A 26.5 × 26.5 mm pocket for a nominal 26 × 26 mm PCB; four M2 points on a nominal 22 × 22 mm pattern and a glass recess. Print the coupon first; physical fit is unverified.

## Compact Waveshare CAD LAB

[Fit-gauge CAD notes (RU)](hardware/Compact_Waveshare_LAB/README_RU.md) · [ZIP](hardware/Compact_Waveshare_LAB/ZARYA_Compact_Waveshare_LAB.zip). Preliminary geometry only, not a finished mount or a firmware compatibility claim. Measure real modules and validate retention before full printing.

[Waveshare variant wiring and firmware status](docs/waveshare/README.md): external GC9A01 uses the current C3 build with backlight verification; the separate [S3 0.2.10-night profile](v0.2.10-night/waveshare-s3/README.md) is now available for manual serial testing with exact relink. No physical testing yet.
