* [X] Look at keep_user_credentials for a basic config so users can flash and add their wifi creds to the captive portal
  https://github.com/esphome/esphome/pull/3813
* [ ] Turn off display at certain times and turn back on

  * [ ] https://esphome.io/components/time/index.html#time-on-time
  * [ ] https://community.home-assistant.io/t/ssd1306-screen-on-off-time-based/143256/2
  * [ ] May need a time source https://esphome.io/components/time/homeassistant.html
  * [ ] See example config in esphome directory
* [X] Air Quality Index calculation

  * [X] https://github.com/handro123/AirGradient-DIY-Pro-ESPHome/blob/main/pm25_to_aqi_us.h
* [X] Get screenshots of current config for Pro versions
* [X] Google fonts so no download needed
* [X] Fallback hotspot

  * [X] Remove password
  * [X] Add serial hex?
* [X] Try swapping large seconds for 'min' values

  * [X] https://esphome.io/guides/configuration-types#config-time
* [X] Test screen rotation for comment
* [X] Consider skip_initial for some sensors for reboot safety
* [X] [Sensor Component — ESPHome](https://esphome.io/components/sensor/#skip-initial)
* [X] Remove encryption keys before going final
* [X] Should senseair update interval be default of 60s or leave at 30?
* [X] Hold button for CO2 calibration
* [X] software switches to enable/disable different display page types
* [ ] Github action to build new versions

  * [ ] [esphome/build-action (github.com)](https://github.com/esphome/build-action)
  * [ ] docker run -it -v /home/pi/docker/esphome/config:/config:rw esphome/esphome esphome config release-ag-one.yaml > config/release-ag-one-full.yaml
* [X] Standardize font on AG Basic to match Pro

  * [X] Also make sure to enable switching between F and C with toggle switch
* [X] New main screen layout from other user

  * [X] [AirGradient One - Customized MallocArray ESPHome Display - Open AirGradient](https://forum.airgradient.com/t/airgradient-one-customized-mallocarray-esphome-display/1328)
* [X] esp32_improv and improv_serial

  * [X] [https://esphome.io/guides/creators.html](https://esphome.io/guides/creators.html "https://esphome.io/guides/creators.html")
  * [X] [Made for ESPHome — ESPHome](https://esphome.io/guides/made_for_esphome.html)
* [X] dashboard_import and project information

  * [X] [https://esphome.io/guides/creators.html](https://esphome.io/guides/creators.html "https://esphome.io/guides/creators.html")
* [X] Packages to use github URL instead of local files
* [X] S8 ABC to a single switch that sets disable/enable instead of two separate buttons
* [X] Update README to include screenshots of added features
* [X] Update REAdME to include mention of breaking changes in 1.0.0 for device name and CO2 sensor name change
* [X] Script to generate full configs

  * [X] config/generate_full_config.sh
* [X] LED lights to map to PM2.5 values
* [X] LED Brightness immediately after value change of slider instead of on evaluation of condition
* [X] Outdoor temp/humidity compensation
* [X] Fix AQI taking 50 minutes to populate
* [X] Try removing Captive Portal to see how much memory is freed up and consider moving to separate package
* [ ] Remove Font characters not needed.  Only numbers and nA for the larger ones and identify other needed characters. Monitor memory usage
* [ ] Factory reset all devices and see if memory changes
* [X] Add commented out lines for extended life options and SHT3x for easier identification
* [ ] Try out ESP-IDF after http_request changes https://esphome.io/components/esp32.html#esp-idf-framework
* [X] Add raw temp handling in API JSON block for outdoor monitors and decide what to do with indoor monitors
* [X] Add PM2.5 correction from EPA and add an uncorrected package
* [ ] Font smoothing in the font/display option
* [X] Test HTTPS for API upload

```bash
sudo rm .esphome/packages -rf
```

Reduce memory footprint

AG Basic

| col1     | Standard | Remove Captive Portal | Remove AP from wifi and captive | Only removing glyphs |
| -------- | -------- | --------------------- | ------------------------------- | -------------------- |
| AG Basic | 22,100   | 22,700                | 22,776                          | 22,088 (No change)   |
|          |          |                       |                                 |                      |

[ApiClient] Info: Post uri: http://hw.airgradient.com/sensors/airgradient:84fce6025638/measures
[ApiClient] Info: Post data: {"wifi":-58,"rco2":787,"pm01":0,"pm02":0,"pm10":0,"pm003Count":168,"atmp":20.63,"rhum":53,"tvocIndex":0,"tvocRaw":31160,"noxIndex":0,"noxRaw":17253,"bootCount":0}
ESP_ERR_NVS_NOT_ENOUGH_SPACE

Seeing devices reboot with reason:
Timer Group 0 Watch Dog Reset Digital Core
At the same time, devices with the official firmware are giving purple indicator lights and asking to be added to the dashboard again, so the dashboard is not available fully

ESP32:
Seeing Heap Free dip down below 160,000 or 175kb

Without esp32_improv

RAM:   [=         ]  11.8% (used 38572 bytes from 327680 bytes)

Flash: [======    ]  63.4% (used 1163214 bytes from 1835008 bytes)

With esp32_improv

RAM:   [==        ]  17.8% (used 58164 bytes from 327680 bytes)
Flash: [==========]  97.1% (used 1781260 bytes from 1835008 bytes)

HARDWARE: ESP32C3 160MHz, 320KB RAM, 4MB Flash

[15:11:55]**[D][esp8266.preferences:238]: Saving preferences to flash...**
[15:12:30]**[D][http_request:099]: HTTP Request completed; URL: http://hw.airgradient.com/sensors/airgradient:f4bc8c/measures; Code: 200; Duration: 595 ms**
[15:15:01]**[D][http_request:099]: HTTP Request completed; URL: http://hw.airgradient.com/sensors/airgradient:f4bc8c/measures; Code: 200; Duration: 1445 ms**
[15:17:30]**[W][http_request:086]: HTTP Request failed; URL: http://hw.airgradient.com/sensors/airgradient:f4bc8c/measures; Error: connection lost; Duration: 271 ms**
[15:20:04]**[D][http_request:099]: HTTP Request completed; URL: http://hw.airgradient.com/sensors/airgradient:f4bc8c/measures; Code: 200; Duration: 4660 ms**
[15:22:30]**[W][http_request:086]: HTTP Request failed; URL: http://hw.airgradient.com/sensors/airgradient:f4bc8c/measures; Error: connection lost; Duration: 266 ms**
[15:22:54]**[E][uart:015]: Reading from UART timed out at byte 8!**
[15:22:54]**[W][senseair:024]: Reading data from SenseAir failed!**
[15:23:54]**[W][senseair:030]: Invalid preamble from SenseAir! 30000ee0 014e7cfd fe040800 00**
[15:25:03]**[D][http_request:099]: HTTP Request completed; URL: http://hw.airgradient.com/sensors/airgradient:f4bc8c/measures; Code: 200; Duration: 3589 ms**
[15:27:30]**[W][http_request:086]: HTTP Request failed; URL: http://hw.airgradient.com/sensors/airgradient:f4bc8c/measures; Error: connection lost; Duration: 270 ms**
[15:29:54]**[E][uart:015]: Reading from UART timed out at byte 9!**
[15:29:54]**[W][senseair:024]: Reading data from SenseAir failed!**
[15:29:54]**[W][pmsx003:150]: PMSX003 length 0 doesn't match. Are you using the correct PMSX003 type?**
[15:30:01]**[D][http_request:099]: HTTP Request completed; URL: http://hw.airgradient.com/sensors/airgradient:f4bc8c/measures; Code: 200; Duration: 1291 ms**
[15:30:54]**[W][senseair:030]: Invalid preamble from SenseAir! 38000760 01030046 2afe0408 00**
[15:32:30]**[W][http_request:086]: HTTP Request failed; URL: http://hw.airgradient.com/sensors/airgradient:f4bc8c/measures; Error: connection lost; Duration: 268 ms**
[15:35:01]**[D][http_request:099]: HTTP Request completed; URL: http://hw.airgradient.com/sensors/airgradient:f4bc8c/measures; Code: 200; Duration: 719 ms**
[15:37:29]**[W][pmsx003:169]: PMSX003 checksum mismatch! 0x172!=0x40EE**
[15:37:30]**[D][http_request:099]: HTTP Request completed; URL: http://hw.airgradient.com/sensors/airgradient:f4bc8c/measures; Code: 200; Duration: 585 ms**
[15:40:00]**[D][http_request:099]: HTTP Request completed; URL: http://hw.airgradient.com/sensors/airgradient:f4bc8c/measures; Code: 200; Duration: 633 ms**
[15:42:31]**[D][http_request:099]: HTTP Request completed; URL: http://hw.airgradient.com/sensors/airgradient:f4bc8c/measures; Code: 200; Duration: 774 ms**
[15:42:54]**[E][uart:015]: Reading from UART timed out at byte 7!**
[15:42:54]**[W][senseair:024]: Reading data from SenseAir failed!**
[15:42:54]**[W][pmsx003:150]: PMSX003 length 0 doesn't match. Are you using the correct PMSX003 type?**
[15:43:54]**[W][senseair:030]: Invalid preamble from SenseAir! 18800370 014efefe 04080000 00**
[15:45:01]**[D][http_request:099]: HTTP Request completed; URL: http://hw.airgradient.com/sensors/airgradient:f4bc8c/measures; Code: 200; Duration: 702 ms**
[15:47:31]**[D][http_request:099]: HTTP Request completed; URL: http://hw.airgradient.com/sensors/airgradient:f4bc8c/measures; Code: 200; Duration: 944 ms**
[15:49:54]**[E][uart:015]: Reading from UART timed out at byte 10!**
[15:49:54]**[W][senseair:024]: Reading data from SenseAir failed!**
[15:50:04]**[D][http_request:099]: HTTP Request completed; URL: http://hw.airgradient.com/sensors/airgradient:f4bc8c/measures; Code: 200; Duration: 4024 ms**
[15:50:54]**[W][senseair:030]: Invalid preamble from SenseAir! 38000600 000102de c7e2fe04 08**

How to maybe use the C3 and get usb logging:

i *think*  you have to do than by running esphome from the command line, but as you're using c3 without usb-uart bridge i suspect you need to first run `esphome run troublesome-c3.yaml` with the usb-jtag/usb-cdc port for upload and then `esphome logs troublesome-c3.yaml` with the ftdi hooked up to uart to see if that gets esphome to decode it for you.

(or if you're using esp-idf now then you can use  hardware_uart: USB_SERIAL_JTAG or  hardware_uart: USB_CDC and get away with just the run command).

Fonts to try:

# Comfortaa

Bold on large letters looks good.  TVOC letters need a bit smaller when bolded

Chakra Petch

# Josefin Sans

Noto Sans Display

- Even spacing. A bit less impactful but might be cleaner.  TVOC is a bit large, needs down one size
-

ADLaM Display

- Looks good in larger letters, but smaller ones are hard to
