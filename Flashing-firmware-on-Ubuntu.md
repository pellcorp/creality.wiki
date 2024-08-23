**THIS IS A RISKY OPERATION YOU COULD EASILY BRICK YOUR CARTO**

**IMPORTANT:** Do not follow these instructions unless you have a USB V3 Carto!!!!!!
# Flashing firmware on Ubuntu

## Install some deps on Ubuntu 

```
sudo apt-get install virtualenv python3-dev python3-pip libffi-dev build-essential
```
## Clone Klipper

```
git clone "https://github.com/Klipper3d/klipper" $HOME/carto/klipper
```

## Setup Klipper Virtual Env

```
mkdir -p $HOME/carto
virtualenv --system-site-packages $HOME/carto/klippy-env
$HOME/carto/klippy-env/bin/pip3 install -r $HOME/carto/klipper/scripts/klippy-requirements.txt
```

## Clone Carto_TAP

```
git clone "https://YOUR_GITHUB_USERNAME:CLASSIC_GITHUB_TOKEN@github.com/Cartographer3D/Carto_TAP.git" $HOME/carto/Carto_TAP
```

- Replace `YOUR_GITHUB_USERNAME` with your github username.
- Replace `CLASSIC_GITHUB_TOKEN` with the token you created earlier, in the example that would be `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`

## Flashing

### Enable Bootloader

```
CARTO_DEV=$(ls /dev/serial/by-id/usb-Cartographer*)
cd $HOME/carto/klipper/scripts
$HOME/carto/klippy-env/bin/python -c "import flash_usb as u; u.enter_bootloader('$CARTO_DEV')"
```

You should see a message like:

```
Entering bootloader on /dev/serial/by-id/usb-Cartographer_614e_16000C000F43304253373820-if00
```

### Flashing

```
cd $HOME/carto/Carto_TAP/FW/V2-V3/
CATAPULT_DEV=$(ls /dev/serial/by-id/usb-katapult*)
$HOME/carto/klippy-env/bin/python $HOME/carto/klipper/lib/canboot/flash_can.py -f usb.bin -d $CATAPULT_DEV
```

## Restoring V4.0.0 Firmware

### Clone cartographer-klipper repo

```
git clone "https://github.com/Cartographer3D/cartographer-klipper.git" $HOME/carto/cartographer-klipper
```

## Flashing

### Enable Bootloader

```
CARTO_DEV=$(ls /dev/serial/by-id/usb-Cartographer*)
cd $HOME/carto/klipper/scripts
$HOME/carto/klippy-env/bin/python -c "import flash_usb as u; u.enter_bootloader('$CARTO_DEV')"
```

You should see a message like:

```
Entering bootloader on /dev/serial/by-id/usb-Cartographer_614e_16000C000F43304253373820-if00
```

### Flashing

```
cd $HOME/carto/cartographer-klipper/firmware/v2-v3/
CATAPULT_DEV=$(ls /dev/serial/by-id/usb-katapult*)
$HOME/carto/klippy-env/bin/python $HOME/carto/klipper/lib/canboot/flash_can.py -f Cartographer_USB_4_0_0_8kib_offset.bin -d $CATAPULT_DEV
```
