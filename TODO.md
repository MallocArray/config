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
* [ ] Test screen rotation for comment
* [ ] Consider skip_initial for some sensors for reboot safety
* [ ] [Sensor Component — ESPHome](https://esphome.io/components/sensor/#skip-initial)
* [X] Remove encryption keys before going final
* [ ] Should senseair update interval be default of 60s or leave at 30?
* [ ] Hold button for CO2 calibration
* [ ] software switches to enable/disable different display page types
* [ ] Github action to build new versions

  * [ ] [esphome/build-action (github.com)](https://github.com/esphome/build-action)

Errors:

[13:19:56]**[W][api.connection:1126]: Home Assistant 2023.8.4 (192.168.2.177): Packet write failed OUT_OF_MEMORY errno=11**

Could not allocate memory for JSON document! Requested 480 bytes, largest free heap block: 480 bytes

[17:44:48]**[D][api.connection:1031]: Home Assistant 2023.8.4 (192.168.2.177): Connected successfully**
[17:44:48]**[D][sgp4x:275]: Sensor has not collected enough samples yet. (37/90) VOC index is: 0**
[17:44:48]**[W][api.connection:1127]: Home Assistant 2023.8.4 (192.168.2.177): Packet write failed OUT_OF_MEMORY errno=11**
[17:44:48]**[D][api:102]: Accepted 192.168.2.177**
[17:44:48]**[W][api.connection:083]: 192.168.2.177: Socket operation failed: HANDSHAKESTATE_SETUP_FAILED errno=11**
