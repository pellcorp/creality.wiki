You need to join the beta programme to get access to https://github.com/Cartographer3D/Carto_TAP

Trying to follow the instructions for setting up Carto TAP is going to lead nowhere good on a K1.   There is no point trying to use the GH client, even if you compile it yourself using MIPS, as it still does not work, but really its not required.

## Generate Classic Token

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
git clone "https://YOUR_GITHUB_USERNAME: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@github.com/Cartographer3D/Carto_TAP.git"
ln -s /usr/data/Carto_TAP/scanner.py /usr/data/klipper/klippy/extras/
sed -i "/klippy\/extras\/scanner.py$/d" "/usr/data/klipper/.git/info/exclude"
echo "klippy/extras/scanner.py" >> "/usr/data/klipper/.git/info/exclude"
/etc/init.d/S55klipper_service restart
```

Replace `YOUR_GITHUB_USERNAME` with your github username and the token you just generated.

Do **not** run the install.sh, it will not work.  The numpy dependency is already installed into klippy-env, it is slightly older than the minimum, but it should still work fine.

## Add Moonraker Entry

You can go ahead and add the moonraker update manager section as in the original guide:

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

## Flashing USB Carto

WIP - this actually does not work as yet but the basics are:

### Enable Bootloader

```
CARTO_DEV=$(ls /dev/serial/by-id/usb-Cartographer*)
cd /usr/data/klipper/scripts
/usr/share/klippy-env/bin/python -c "import flash_usb as u; u.enter_bootloader('$CARTO_DEV')"
```

You should see a message like:
```
Entering bootloader on /dev/serial/by-id/usb-Cartographer_614e_16000C000F43304253373820-if00
```

### Flash Firmware

```
cd /usr/data/Carto_TAP/FW/V2-V3/
CATAPULT_DEV=$(ls /dev/serial/by-id/usb-katapult*)
/usr/share/klippy-env/bin/python /usr/data/klipper/lib/canboot/flash_can.py -f usb.bin -d $CATAPULT_DEV
```
But at this point we just get a timeout, I resorted to just doing it on ubuntu, so
clone klipper and Carto-TAP install a few things onto ubuntu, a shame we can't use k1 for this, such a badly
implemented platform from creality :-(

## Klipper Config

TODO 

https://github.com/Cartographer3D/Carto_TAP?tab=readme-ov-file#klipper-config
