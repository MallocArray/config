docker run -it -v /home/pi/docker/esphome/config:/config:rw esphome/esphome config release-ag-basic.yaml > output.yaml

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
* [X] Consider skip_initial for some sensors for reboot safety
* [X] [Sensor Component — ESPHome](https://esphome.io/components/sensor/#skip-initial)
* [X] Remove encryption keys before going final
* [X] Should senseair update interval be default of 60s or leave at 30?
* [X] Hold button for CO2 calibration
* [ ] software switches to enable/disable different display page types
* [ ] Github action to build new versions

  * [ ] [esphome/build-action (github.com)](https://github.com/esphome/build-action)
  * [ ] docker run -it -v /home/pi/docker/esphome/config:/config:rw esphome/esphome esphome config release-ag-one.yaml > config/release-ag-one-full.yaml
* [ ] Standardize font on AG Basic to match Pro

  * [ ] Also make sure to enable switching between F and C with toggle switch
* [ ] New main screen layout from other user

  * [ ] [AirGradient One - Customized MallocArray ESPHome Display - Open AirGradient](https://forum.airgradient.com/t/airgradient-one-customized-mallocarray-esphome-display/1328)

docker run -it -v /home/pi/docker/esphome/config:/config:rw esphome/esphome config release-ag-one.yaml > config/release-ag-one-full.yaml

docker run -it -v /home/pi/docker/esphome/config:/config:rw esphome/esphome config release-ag-one.yaml > config/release-ag-one-full.yaml
docker run -it -v /home/pi/docker/esphome/config:/config:rw esphome/esphome config release-ag-basic.yaml > config/release-ag-basic-full.yaml
docker run -it -v /home/pi/docker/esphome/config:/config:rw esphome/esphome config release-ag-pro.yaml > config/release-ag-pro-full.yaml
docker run -it -v /home/pi/docker/esphome/config:/config:rw esphome/esphome config release-ag-open-air-co2.yaml > config/release-ag-open-air-co2-full.yaml
