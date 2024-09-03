**THIS IS A RISKY OPERATION YOU COULD EASILY BRICK YOUR CARTO**

**IMPORTANT:** Do not follow these instructions unless you have a USB V3 Carto!!!!!!

**IMPORTANT:** K1 Max Users, if you are using the USB to JST connector that came with your Carto, you might need to adjust the pins on the cable to work with a right angle or stock mount!!!!

# Creating a Live USB Key

If you do not have a Raspberry PI or an Linux Desktop or Server machine, you can create a live USB and boot into that, the following instructions work fine on a Usb Key, just make sure the USB is at least 8GB in size to allow for installing the packages we need and cloning klipper and cartographer-klipper.

https://ubuntu.com/tutorials/try-ubuntu-before-you-install#1-getting-started

# Flashing firmware on Ubuntu

I have plans to verify that firmware.sh can work from a Ubuntu Desktop without klipper installed, but I have not had a chance to verify this yet

https://docs.cartographer3d.com/cartographer-probe/firmware/firmware-updating/via-katapult/usb-flash

## Install some deps on Ubuntu 

```
sudo apt-get install virtualenv python3-dev python3-pip libffi-dev build-essential git
```
## Clone Klipper and Cartographer Repos

```
mkdir -p $HOME/carto
git clone "https://github.com/Klipper3d/klipper" $HOME/carto/klipper
git clone "https://github.com/Cartographer3D/cartographer-klipper.git" $HOME/carto/cartographer-klipper
```

## Setup Klipper Virtual Env

```
mkdir -p $HOME/carto
virtualenv --system-site-packages $HOME/carto/klippy-env
$HOME/carto/klippy-env/bin/pip3 install -r $HOME/carto/klipper/scripts/klippy-requirements.txt
```

## Flashing Survey

### Enable Bootloader

```
CARTO_DEV=$(ls /dev/serial/by-id/usb-Cartographer*)
cd $HOME/carto/klipper/scripts
sudo $HOME/carto/klippy-env/bin/python -c "import flash_usb as u; u.enter_bootloader('$CARTO_DEV')"
```

You should see a message like:

```
Entering bootloader on /dev/serial/by-id/usb-Cartographer_614e_16000C000F43304253373820-if00
```
**Note:** If the carto does not enter bootloader mode, it is possible you forgot to use sudo!

**Note:** If your carto does show up in /dev/serial but won't enter bootloader mode, you will need to fix this with DFU, see
https://docs.cartographer3d.com/cartographer-probe/firmware/broken-katapult-bootloader

### Flashing

```
cd $HOME/carto/cartographer-klipper/firmware/v2-v3/survey/
CATAPULT_DEV=$(ls /dev/serial/by-id/usb-katapult*)
sudo $HOME/carto/klippy-env/bin/python $HOME/carto/klipper/lib/canboot/flash_can.py -f Survey_Cartographer_USB_8kib_offset.bin -d $CATAPULT_DEV
```

**Note:** If the carto does not flash, it is possible you forgot to use sudo!

## Restoring V4.0.0 Firmware

## Flashing

### Enable Bootloader

```
CARTO_DEV=$(ls /dev/serial/by-id/usb-Cartographer*)
cd $HOME/carto/klipper/scripts
sudo $HOME/carto/klippy-env/bin/python -c "import flash_usb as u; u.enter_bootloader('$CARTO_DEV')"
```

You should see a message like:

```
Entering bootloader on /dev/serial/by-id/usb-Cartographer_614e_16000C000F43304253373820-if00
```

**Note:** If the carto does not enter bootloader mode, it is possible you forgot to use sudo!

### Flashing

```
cd $HOME/carto/cartographer-klipper/firmware/v2-v3/
CATAPULT_DEV=$(ls /dev/serial/by-id/usb-katapult*)
sudo $HOME/carto/klippy-env/bin/python $HOME/carto/klipper/lib/canboot/flash_can.py -f Cartographer_USB_4_0_0_8kib_offset.bin -d $CATAPULT_DEV
```

**Note:** If the carto does not flash, it is possible you forgot to use sudo!