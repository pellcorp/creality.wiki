**THIS IS A RISKY OPERATION YOU COULD EASILY BRICK YOUR CARTO**

**IMPORTANT:** Do not follow these instructions unless you have a USB V3 Carto!!!!!!

**PLEASE NOTE:**  There have been some signicant updates to Carto TAP, so some of the instructions below are wrong, I will try and fix them this week, flashing the Carto should not have changed.

You need to join the beta programme to get access to https://github.com/Cartographer3D/Carto_TAP

Refer to https://github.com/Cartographer3D/Carto_TAP?tab=readme-ov-file#enrol-onto-the-carto_tap-github for more information on this, you will need to do this step first, otherwise `https://github.com/Cartographer3D/Carto_TAP` will return a 404 error.

You will need to flash the BETA firmware onto your Carto separately, it is NOT possible to flash the firmware from your K1, refer to the [Flashing Beta Firmware on Ubuntu](#flashing-beta-firmware-on-ubuntu) for a way to do this on a Ubuntu desktop.

Trying to follow the instructions for setting up Carto TAP is going to lead nowhere good on a K1.   There is no point trying to use the GH client, even if you compile it yourself using MIPS, as it still does not work, but really its not required.

## Generate Classic Token

**WARNING:** Classic Github tokens provide access to all your repos even private ones, so use with care, and revoke as soon as you do not need them anymore!!!   Here is some sober reading about why classic tokens are a last resort: https://jfrog.com/blog/leaked-pypi-secret-token-revealed-in-binary-preventing-suppy-chain-attack/

Instead you can just generate a classic token, start from here:

https://github.com/settings/tokens

Generate a classic token and in Select scopes select all of repo and admin:org read:org, it should look like this:

![image](https://github.com/user-attachments/assets/12259dcc-175e-45c8-acb6-47a5c078619a)

Generate the token and you get this back, don't click off this page as you can't see the token again after you do:
![image](https://github.com/user-attachments/assets/6fdcd03c-7790-4d21-b3d9-28da5a99546d)

## Clone Repo

And then do the clone and soft link scanner.py into klippy extras:

```
cd /usr/data
git clone "https://YOUR_GITHUB_USERNAME:CLASSIC_GITHUB_TOKEN@github.com/Cartographer3D/Carto_TAP.git"
ln -sf /usr/data/Carto_TAP/scanner.py /usr/data/klipper/klippy/extras/
sed -i "/klippy\/extras\/scanner.py$/d" "/usr/data/klipper/.git/info/exclude"
echo "klippy/extras/scanner.py" >> "/usr/data/klipper/.git/info/exclude"
/etc/init.d/S55klipper_service restart
```

- Replace `YOUR_GITHUB_USERNAME` with your github username.
- Replace `CLASSIC_GITHUB_TOKEN` with the token you created earlier, in the example that would be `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`

Do **not** run the install.sh, it will not work.  The numpy dependency is already installed into klippy-env, it is slightly older than the minimum, but it should still work fine.

## Add Moonraker Entry

You can go ahead and add the moonraker update manager section, I have modified it to use the correct K1 paths.  I have also removed reference to the python env and the install.sh because that won't work correctly.

Add the following lines to your moonraker.cfg file, note I have removed the call to install.sh, as it won't work on the K1.

```
[update_manager CartographerSurveyBeta]
type: git_repo
path: /usr/data/Carto_TAP
origin: https://github.com/Cartographer3D/Carto_TAP.git
is_system_service: False
managed_services: klipper
info_tags:
  desc=Cartographer Survey - BETA
```

**IMPORTANT:** The classic token will be visible from Fluidd or Mainsail Software updates section, so its not an ideal solution, but its the best one I have come up with so far.

## Klipper Config

Only do the section replacing `[cartographer]` with `[scanner]`, do not change anything to do with adxl, the K1 uses the adxl in the tool head for input shaping, so we do not change that bit for carto tap.

So just this section, excluding the adxl change!
https://github.com/Cartographer3D/Carto_TAP?tab=readme-ov-file#modifying-old-configuration

## Cleaning up SAVE_CONFIG

You need to remove any saved cartographer models from the bottom of your printer.cfg

## Calibrate Your Probe

https://github.com/Cartographer3D/Carto_TAP?tab=readme-ov-file#calibrate-your-probe

```
G28 X Y
G0 X150 Y150 (your bed center)
CARTOGRAPHER_CALIBRATE METHOD=MANUAL
SAVE_CONFIG
```

## Setting the correct threshold

https://github.com/Cartographer3D/Carto_TAP?tab=readme-ov-file#setting-the-correct-threshold

```
G28 X Y
G0 X150 Y150 (your bed center)
CARTOGRAPHER_THRESHOLD_SCAN MIN=400 MAX=3500
```

Update threshold `detect_threshold_z` in the `[scanner]` config section.
SAVE CONFIG AND RESTART

## Optimize Z-Offset

Begin a Print
Babystep Z down to perfect height

```
SAVE_TAP_OFFSET
SAVE_CONFIG
```

**Note:** If you have defined `[scanner]` in a separate include, this last probably won't work, you either need to move the `[scanner]` section to printer.cfg, or else manually define a small section in printer.cfg

```
[scanner]
z_offset = 0.0
```

## Print Start

You should continue to use your existing print start macro

https://github.com/Cartographer3D/Carto_TAP?tab=readme-ov-file#print-start

# Flashing Beta firmware on Ubuntu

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
