```
filename=ag-pro-stock.yaml
docker run -it -v /home/pi/docker/esphome/config:/config:rw esphome/esphome logs $filename > $filename-2023-01-17.logs
```


Standard config on D1 Mini


Heap Free hovering around 10,000 - 12,000 and reboots from watchdog, with or without Upload switch

Multiple reboots


Test 2:

Trying to remove the Upload package which saves on space from no http_request and json packages








[12:57:47][W][http_request.arduino:058]: Using HTTP on Arduino version >= 3.1 is **very** slow. Consider setting framework version to 3.0.2 in your YAML, or use HTTPS
