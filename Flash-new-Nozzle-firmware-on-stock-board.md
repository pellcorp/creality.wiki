If you are about to swap your crappy MIPS k1 board for something that is actually speedy, like a Manta, you can quickly get latest firmware onto your nozzle before trashing the board with the following:

```
git clone https://github.com/pellcorp/klipper.git /usr/data/klipper
cp /etc/init.d/S13mcu_update /usr/data/S13mcu_update.old
wget --no-check-certificate https://raw.githubusercontent.com/pellcorp/creality/main/k1/services/S13mcu_update -o /etc/init.d/S13mcu_update
sync
```

This assumes you are not currently running updated k1-klipper firmware or anything.


