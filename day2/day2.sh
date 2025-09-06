#!/bin/bash

cd iot_logger/
cd logs
touch temperature.log
cd ..
cd scripts
touch sensor_script.py
cd ..
cp /etc/services data
grep -E "http|ssh" services
grep -e '^t' -e '[0-9]' services
find / -type f -name "*.txt"
ln logs/temperature.log hardlink_temperature.log
ln -s logs/temperature.log symlink_temperature.log
tree

