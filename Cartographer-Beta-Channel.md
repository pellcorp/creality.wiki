# Switching to Beta

## Flash Cartographer with 5.1.0

So in the Flashing Cartographer page, make sure you `git switch beta` for cartographer-klipper

```
cd $HOME/cartographer-klipper
git fetch
git switch beta
sudo $HOME/klippy-env/bin/python $HOME/klipper/lib/canboot/flash_can.py -f $HOME/cartographer-klipper/firmware/v2-v3/survey/5.1.0/Survey_Cartographer_K1_USB_8kib_offset.bin -d $CATAPULT_DEV
```

## Change cartographer.conf

Change the channel from `stable` to `dev`
Add or modify the `primary_branch` attribute and set it to `beta`

![image](https://github.com/user-attachments/assets/7ee4dc88-f80e-4291-9488-f47b44182387)

## Login to your printer and run these commands:

```
cd /usr/data/cartographer-klipper
git fetch
git switch beta
cd ~
/usr/share/klippy-env/bin/python3 -m compileall /usr/data/klipper/klippy
/etc/init.d/S56moonraker_service restart
/etc/init.d/S55klipper_service restart
```

Now you are on the beta

# Switching back to Stable

## Flash Cartographer according to the normal process

```
cd $HOME/cartographer-klipper
git fetch
git switch master
CATAPULT_DEV=$(ls /dev/serial/by-id/usb-katapult*)
sudo $HOME/klippy-env/bin/python $HOME/klipper/lib/canboot/flash_can.py -f $HOME/cartographer-klipper/firmware/v2-v3/survey/5.0.0/Survey_Cartographer_K1_USB_8kib_offset.bin -d $CATAPULT_DEV
```

## Change cartographer.conf

Change the channel from `dev` to `stable`
Add or modify the `primary_branch` attribute and set it to `master`

![image](https://github.com/user-attachments/assets/93d83c70-d992-4ef1-bb57-497684cd96db)

## Login to your printer and run these commands:

```
cd /usr/data/cartographer-klipper
git fetch
git switch master
cd ~
cd ~
/usr/share/klippy-env/bin/python3 -m compileall /usr/data/klipper/klippy
/etc/init.d/S56moonraker_service restart
/etc/init.d/S55klipper_service restart
```

Now you are on the stable
