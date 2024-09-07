**THIS IS A RISKY OPERATION YOU COULD EASILY BRICK YOUR CARTO**

**IMPORTANT:** Do not follow these instructions unless you have a USB V3 Carto!!!!!!

**IMPORTANT:** K1 Max Users, if you are using the USB to JST connector that came with your Carto, you might need to adjust the pins on the cable to work with a right angle or stock mount!!!!

# Creating a Live USB Key

If you do not have a Raspberry PI or an Linux Desktop or Server machine, you can create a live USB and boot into that, the following instructions work fine on a Usb Key, just make sure the USB is at least 8GB in size to allow for installing the packages we need and cloning klipper and cartographer-klipper.

https://ubuntu.com/tutorials/try-ubuntu-before-you-install#1-getting-started

# Install some deps on Ubuntu 

```
sudo apt-get install virtualenv python3-dev python3-pip libffi-dev build-essential git
```

# Clone Klipper

```
git clone "https://github.com/Klipper3d/klipper" $HOME/klipper
```

# Setup Klipper Virtual Env

```
virtualenv --system-site-packages $HOME/klippy-env
$HOME/klippy-env/bin/pip3 install -r $HOME/klipper/scripts/klippy-requirements.txt
```

# Flashing K1 Carto Touch V5.0.0 Firmware

This firmware is provided by Richard from Cartographer3d.com for testing specifically on the K1, K1M and K1C, it is recommended to use this firmware over the official Survey Firmware on K1, K1M and K1C to avoid stuttering for bed meshes.  I am hosting this new firmware locally for now, but hopefully it will become available from cartographer-klipper soon.

## Enable Bootloader

```
CARTO_DEV=$(ls /dev/serial/by-id/usb-Cartographer*)
cd $HOME/klipper/scripts
sudo $HOME/klippy-env/bin/python -c "import flash_usb as u; u.enter_bootloader('$CARTO_DEV')"
```

You should see a message like:

```
Entering bootloader on /dev/serial/by-id/usb-Cartographer_614e_16000C000F43304253373820-if00
```
**Note:** If the carto does not enter bootloader mode, it is possible you forgot to use sudo!

**Note:** If your carto does show up in /dev/serial but won't enter bootloader mode, you will need to fix this with DFU, see
https://docs.cartographer3d.com/cartographer-probe/firmware/broken-katapult-bootloader

## Flashing

```
wget https://github.com/pellcorp/creality/raw/main/k1/firmware/K1_Carto_Touch_USB_8kib_offset.bin -O /tmp/K1_Carto_Touch_USB_8kib_offset.bin
CATAPULT_DEV=$(ls /dev/serial/by-id/usb-katapult*)
sudo $HOME/klippy-env/bin/python $HOME/klipper/lib/canboot/flash_can.py -f /tmp/K1_Carto_Touch_USB_8kib_offset.bin -d $CATAPULT_DEV
```

**Note:** If the carto does not flash, it is possible you forgot to use sudo!

# Flashing Carto Touch V5.0.0 Firmware

**WARNING:** This firmware causes serious stuttering when doing bed meshes on K1, K1M and K1C, it is recommended to use the above K1 specific Carto Touch firmware instead.

## Enable Bootloader

```
CARTO_DEV=$(ls /dev/serial/by-id/usb-Cartographer*)
cd $HOME/klipper/scripts
sudo $HOME/klippy-env/bin/python -c "import flash_usb as u; u.enter_bootloader('$CARTO_DEV')"
```

You should see a message like:

```
Entering bootloader on /dev/serial/by-id/usb-Cartographer_614e_16000C000F43304253373820-if00
```
**Note:** If the carto does not enter bootloader mode, it is possible you forgot to use sudo!

**Note:** If your carto does show up in /dev/serial but won't enter bootloader mode, you will need to fix this with DFU, see
https://docs.cartographer3d.com/cartographer-probe/firmware/broken-katapult-bootloader

## Flashing

```
wget https://github.com/Cartographer3D/cartographer-klipper/raw/master/firmware/v2-v3/survey/Survey_Cartographer_USB_8kib_offset.bin -O /tmp/Survey_Cartographer_USB_8kib_offset.bin
CATAPULT_DEV=$(ls /dev/serial/by-id/usb-katapult*)
sudo $HOME/klippy-env/bin/python $HOME/klipper/lib/canboot/flash_can.py -f /tmp/Survey_Cartographer_USB_8kib_offset.bin -d $CATAPULT_DEV
```

**Note:** If the carto does not flash, it is possible you forgot to use sudo!

# Flashing Carto Scan V4.0.0 Firmware

## Enable Bootloader

```
CARTO_DEV=$(ls /dev/serial/by-id/usb-Cartographer*)
cd $HOME/klipper/scripts
sudo $HOME/klippy-env/bin/python -c "import flash_usb as u; u.enter_bootloader('$CARTO_DEV')"
```

You should see a message like:

```
Entering bootloader on /dev/serial/by-id/usb-Cartographer_614e_16000C000F43304253373820-if00
```

**Note:** If the carto does not enter bootloader mode, it is possible you forgot to use sudo!

## Flashing

```
wget https://github.com/Cartographer3D/cartographer-klipper/raw/master/firmware/v2-v3/Cartographer_USB_4_0_0_8kib_offset.bin -O /tmp/Cartographer_USB_4_0_0_8kib_offset.bin
CATAPULT_DEV=$(ls /dev/serial/by-id/usb-katapult*)
sudo $HOME/klippy-env/bin/python $HOME/klipper/lib/canboot/flash_can.py -f /tmp/Cartographer_USB_4_0_0_8kib_offset.bin -d $CATAPULT_DEV
```

**Note:** If the carto does not flash, it is possible you forgot to use sudo!
