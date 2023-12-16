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
* [X] Hold button for CO2 calibration
* [ ] software switches to enable/disable different display page types
* [ ] Github action to build new versions

  * [ ] [esphome/build-action (github.com)](https://github.com/esphome/build-action)
