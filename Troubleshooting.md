```
filename=ag-pro-stock.yaml
docker run -it -v /home/pi/docker/esphome/config:/config:rw esphome/esphome logs $filename > $filename-2023-01-17.logs
```


Standard config on D1 Mini


Heap Free hovering around 10,000 - 12,000 and reboots from watchdog, with or without Upload switch

Multiple reboots


Test 2:

Trying to remove the Upload package which saves on space from no http_request and json packages
