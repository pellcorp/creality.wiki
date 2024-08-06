```
git clone https://github.com/pellcorp/klipper.git /usr/data/klipper
cp /etc/init.d/S13mcu_update /usr/data/S13mcu_update.old
wget --no-check-certificate https://raw.githubusercontent.com/pellcorp/creality/main/k1/services/S13mcu_update -o /etc/init.d/S13mcu_update
sync
```
