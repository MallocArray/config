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
* [ ] Standardize font on AG Basic to match Pro

  * [ ] Also make sure to enable switching between F and C with toggle switch
* [X] New main screen layout from other user

  * [X] [AirGradient One - Customized MallocArray ESPHome Display - Open AirGradient](https://forum.airgradient.com/t/airgradient-one-customized-mallocarray-esphome-display/1328)
* [X] esp32_improv and improv_serial

  * [X] [https://esphome.io/guides/creators.html](https://esphome.io/guides/creators.html "https://esphome.io/guides/creators.html")
  * [X] [Made for ESPHome — ESPHome](https://esphome.io/guides/made_for_esphome.html)
* [ ] dashboard_import and project information

  * [ ] [https://esphome.io/guides/creators.html](https://esphome.io/guides/creators.html "https://esphome.io/guides/creators.html")
* [X] Packages to use github URL instead of local files
* [X] S8 ABC to a single switch that sets disable/enable instead of two separate buttons
* [X] Update README to include screenshots of added features
* [X] Update REAME to include mention of breaking changes in 1.0.0 for device name and CO2 sensor name chnage
* [X] Script to generate full configs

  * [ ] config/generate_full_config.sh

```bash
sudo rm config/.esphome/packages -rf
```

Without esp32_improv

RAM:   [=         ]  11.8% (used 38572 bytes from 327680 bytes)

Flash: [======    ]  63.4% (used 1163214 bytes from 1835008 bytes)

With esp32_improv

RAM:   [==        ]  17.8% (used 58164 bytes from 327680 bytes)
Flash: [==========]  97.1% (used 1781260 bytes from 1835008 bytes)


HARDWARE: ESP32C3 160MHz, 320KB RAM, 4MB Flash
