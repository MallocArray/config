function generate_full_config() {
  filename=$1
  # Generate the full config file to a new directory
  docker run -it -v /home/pi/docker/esphome/config:/config:rw ghcr.io/esphome/esphome config $filename > full_config/$filename
  # Delete the last line of the file which is a color character, then remove any INFO lines from ESPHome config command
  grep -vE 'INFO Cloning|INFO Configuration|INFO ESPHome|INFO Reading' full_config/$filename > full_config/scrubbed.yaml && mv full_config/scrubbed.yaml full_config/$filename
  # Remove the last line from the config, which is a color character
  sed -i '$d' full_config/$filename
}

sudo rm .esphome/packages -rf

generate_full_config "release-ag-one.yaml"
generate_full_config "release-ag-pro.yaml"
generate_full_config "release-ag-open-air-o-1pst.yaml"
generate_full_config "release-ag-open-air-o-1ppt.yaml"
generate_full_config "release-ag-basic.yaml"


for file in release-*; do
    mv -- "full_config/$file" "full_config/${file#release-}"
done
