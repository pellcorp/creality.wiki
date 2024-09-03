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

# Clone Klipper and Cartographer Repos

```
git clone "https://github.com/Klipper3d/klipper" $HOME/klipper
git clone "https://github.com/Cartographer3D/cartographer-klipper.git" $HOME/cartographer-klipper
```

# Setup Klipper Virtual Env

```
virtualenv --system-site-packages $HOME/klippy-env
$HOME/klippy-env/bin/pip3 install -r $HOME/klipper/scripts/klippy-requirements.txt
```

# Flashing Carto Touch V5.0.0 Firmware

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
cd $HOME/cartographer-klipper/firmware/v2-v3/survey/
CATAPULT_DEV=$(ls /dev/serial/by-id/usb-katapult*)
sudo $HOME/klippy-env/bin/python $HOME/carto/klipper/lib/canboot/flash_can.py -f Survey_Cartographer_USB_8kib_offset.bin -d $CATAPULT_DEV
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
cd $HOME/cartographer-klipper/firmware/v2-v3/
CATAPULT_DEV=$(ls /dev/serial/by-id/usb-katapult*)
sudo $HOME/klippy-env/bin/python $HOME/carto/klipper/lib/canboot/flash_can.py -f Cartographer_USB_4_0_0_8kib_offset.bin -d $CATAPULT_DEV
```

**Note:** If the carto does not flash, it is possible you forgot to use sudo!
