# THIS IS A DRAFT NOT READY FOR EXECUTION

# What is this?

Instructions on setting up your K1 with a Microprobe (Blouch or Crtouch can work too), Fluidd, Guppyscreen, latest klipper and no creality gcode!

# Is this for me?

- This guide is for anyone who wants to use a Microprobe, Bltouch or Crtouch with their K1, and use latest klipper and no Creality Gcode.

- If you wish to keep using the nozzle for levelling and z-offset, this is not the guide you are looking for!

- If you wish to use a cartogropher probe, this is is not the guide you are looking for, check out this instead: https://discord.com/channels/1154500511777693819/1185022622933733477

- If you want to use your strain guages but not prtouch, then check this out instead:
https://github.com/cryoz/K1_tenso_manual/blob/main/README_ENG.md

# Assumptions

**This guide currently assumes a K1 Speedy, there is no support as yet for K1 Max or K1C!!!!!!**

I have made the assumption that you have a physically mounted Microprobe, Bltouch or CrTouch and connected it to the toolhead board with the right cable.

If you need more help with that, you can take a look at one of these guides:

- https://github.com/pellcorp/creality/wiki/BIQU-MicroProbe-v2
- https://github.com/pellcorp/creality/wiki/K1-Bltouch

## Using my custom rooted firmware

For the rest of this guide I am assuming you have installed my pre-rooted version of k1 firmware 1.3.3.8, with the version number 6.1.3.3.8.

You can download the image here: https://github.com/pellcorp/downloads/blob/main/creality/k1/firmware/CR4CU220812S11_ota_img_V6.1.3.3.8.img

## Factory Reset 

You **must** do a factory reset before following this guide.  

Do a factory reset using either:

### Wipe All via wipe data service

Executing: `echo "all" | nc -U /var/run/wipe.sock` from the command line

# Restore to default from display

You can find this on the display, this will require you to redo wifi 

### Emergency Factory Reset

Create a empty file on the USB key called `emergency_factory_reset`, and run `/etc/init.d/S51factoryreset start`, this method is also available if you screw something up and need to force a factory reset, you do this by having that file on the USB key and power cycling the printer.

**IMPORTANT:** Thhe S51factoryreset will rename the `emergency_factory_reset` to `emergency_factory_reset.old` to avoid a boot loop, so if you need to use this method again you will need to rename the file.

## USB key plugged in with debugmode_JumpSelftest

To skip the start up checks you will be asked to go through if you do the factory reset via the Restore to default from display!
This is essential if you have a probe mounted on the back, to avoid any homing that would damage your probe or print head.

Just make sure there is an empty file called `debugmode_JumpSelftest` on the USB key, you can even do it from the cli of the k1 like so:

```
touch /tmp/udisk/sda1/debugmode_JumpSelftest
```

**Source:** https://guilouz.github.io/Creality-Helper-Script-Wiki/firmwares/install-and-update-rooted-firmware-k1/#skip-the-startup-self-check

# The Installation Steps

## Root the printer

If you are using my image, your printer is already rooted, otherwise follow this guide:
https://guilouz.github.io/Creality-Helper-Script-Wiki/firmwares/install-and-update-rooted-firmware-k1/#enable-root-access

## Get my repo

A few config files, the moonraker-env.tar.gz and nginx.tar.gz are available in my repo, refer to the readme.md for where I got those files from.

```
git config --global http.sslVerify false
git clone https://github.com/pellcorp/creality.git /usr/data/pellcorp
sync
```

### Emergency Factory Reset

If you are not using my image, you will need to copy the factory reset file:

```
cp /usr/data/pellcorp/k1/S51factoryreset /etc/init.d
sync
```

## Install Moonraker

**IMPORTANT:** The moonraker.conf file references fluidd, klipper and fluidd-config in the update manager section,
so until those are all installed, moonraker may report errors!

```
git clone https://github.com/Arksine/moonraker /usr/data/moonraker
cp /usr/data/pellcorp/k1/S56moonraker_service /etc/init.d/
cp /usr/data/pellcorp/k1/moonraker.conf /usr/data/printer_data/config/
cp /usr/data/pellcorp/k1/notifier.conf /usr/data/printer_data/config/
cp /usr/data/pellcorp/k1/moonraker.secrets /usr/data/printer_data/
tar -zxf /usr/data/pellcorp/k1/moonraker-env.tar.gz -C /usr/data/
sync
```

## Install Nginx

```
tar -zxf /usr/data/pellcorp/k1/nginx.tar.gz -C /usr/data/
cp /usr/data/pellcorp/k1/nginx.conf /usr/data/nginx/nginx/
cp /usr/data/pellcorp/k1/S50nginx_service /etc/init.d/
sync
```

## Disable creality services

```
mkdir -p /usr/data/backup
/etc/init.d/S99start_app stop
mv /etc/init.d/S99start_app /usr/data/backup
```

## Install Fluidd

**IMPORTANT:** We are starting nginx after installing fluidd, otherwise nginx may fail to start because the nginx.conf file references /usr/data/fluidd directory for port 80.

```
mkdir -p /usr/data/fluidd 
/usr/data/pellcorp/k1/curl -s -L "https://github.com/fluidd-core/fluidd/releases/download/v1.30.0/fluidd.zip" -o /usr/data/fluidd.zip
unzip -qd /usr/data/fluidd /usr/data/fluidd.zip
rm /usr/data/fluidd.zip
sync
```

#### Fluid Config

```
git clone https://github.com/fluidd-core/fluidd-config.git /usr/data/fluidd-config
ln -sf /usr/data/fluidd-config/fluidd.cfg /usr/data/printer_data/config/fluidd.cfg
sync
```

You need to add an include to printer.cfg:

```
sed -i '/\[include gcode_macro\.cfg\]/a \[include fluidd\.cfg\]' /usr/data/printer_data/config/printer.cfg
```

**TODO:** It should be possible to configure moonraker update manager to automatically update the fluidd config macros, but the right combination of moonraker.conf steps escapes me for the moment.


## Start moonraker and nginx

Moonraker is ready to be started now along with nginx, we stop the creality services including the web server so nginx can start, when we restart be aware that we will be restarting before installing guppyscreen **so the screen will be blank, this is expected!**

```
/etc/init.d/S56moonraker_service start
/etc/init.d/S50nginx_service start
```

## Install Vanilla Klipper

I have a fork of klipper which is kept up to date with upstream, plus it has a mcu.py fix for a timeout and has the latest firmware files copied from https://github.com/K1-Klipper/klipper/tree/master/fw/K1.

The following command will install updated klipper:

```
mkdir -p /usr/data/backup
git clone https://github.com/pellcorp/klipper.git /usr/data/klipper
cd /usr/data/klipper
mv /usr/share/klipper /usr/data/backup/
mv /usr/data/printer_data/config/sensorless.cfg /usr/data/backup/
ln -s /usr/data/klipper /usr/share/
cp /usr/data/pellcorp/k1/sensorless.cfg /usr/data/printer_data/config/
mv /etc/init.d/S55klipper_service /usr/data/backup/
cp /usr/data/pellcorp/k1/S55klipper_service /etc/init.d/
/usr/share/klippy-env/bin/python3 -m compileall /usr/data/klipper/klippy
sync
```

The fork of klipper we use is continually rebased on upstream klipper so the head of master will be force pushed when this rebasing occurs, so if you try to `git pull` it won't work you will need to instead `git pull && git reset --hard origin/master`

### Printer.cfg changes

We need to disable a bunch of stuff that is not supported by mainstream klipper:

```
sed -i '/^\[bl24c16f\]/,/^$/d' /usr/data/printer_data/config/printer.cfg
sed -i '/^\[mcu leveling_mcu\]/,/^$/d' /usr/data/printer_data/config/printer.cfg
sed -i '/^\[prtouch_v2\]/,/^$/d' /usr/data/printer_data/config/printer.cfg
sed -i '/^square_corner_max_velocity: 200.0$/d' /usr/data/printer_data/config/printer.cfg
sed -i 's/^\[include gcode_macro\.cfg\]/#\[include gcode_macro\.cfg\]/g' /usr/data/printer_data/config/printer.cfg
sed -i 's/^\[include printer_params\.cfg\]/#\[include printer_params\.cfg\]/g' /usr/data/printer_data/config/printer.cfg
```

**Important:** Do not remove the gcode_macro.cfg include, otherwise guppyscreen will fail to update printer.cfg as part of its installation.

**Note:** `square_corner_max_velocity` was never something that was in upstream klipper, this was added to klippy/toolhead.py by creality only, and thus is not supported by vanilla klipper

## Install Guppyscreen

The following command can be used to install guppyscreen, you will be prompted to Disable all Creality Services, make sure you say y!

![image](https://github.com/pellcorp/creality/assets/274990/83a329e0-7b51-4e18-bbfc-d607d795ad94)

```
sh -c "$(wget --no-check-certificate -qO - https://raw.githubusercontent.com/ballaswag/guppyscreen/main/installer.sh)"
/usr/share/klippy-env/bin/python3 -m compileall /usr/data/klipper/klippy
```

**IMPORTANT:** Do NOT ignore errors from this installer, if it falls over, its possible it could brick your K1 if the ssh service for instance was not enabled!!!!

**Source:** https://github.com/ballaswag/guppyscreen?tab=readme-ov-file

## Setup Probe

You need to delete the existing bed_mesh config as its defined in the separate microprobe.cfg or bltouch.cfg file now

```
sed -i '/^\[bed_mesh\]/,/^$/d' /usr/data/printer_data/config/printer.cfg
```

### Microbrobe

The configuration assumes you are using this mount:
https://www.printables.com/model/867527-k1-biqu-microprobe-mount-remix

If you have a microprobe:

```
cp /usr/data/pellcorp/k1/microprobe.cfg /usr/data/printer_data/config/
```

Add to printer.cfg:

```
sed -i '/\[include gcode_macro\.cfg\]/a \[include microprobe\.cfg\]' /usr/data/printer_data/config/printer.cfg
```

**Note:** This configuration file assumes a microprobe is mounted on the side, you may have to tweak the `[bed_mesh], [screws_tilt_adjust], etc` for a different mount.

### Bltouch

The configuration assumes you are using this mount:
https://www.printables.com/model/666186-creality-k1-bltouch-adapter

If you have a bltouch or crtouch:

```
cp /usr/data/pellcorp/k1/bltouch.cfg /usr/data/printer_data/config/
```

**Note:** This configuration file assumes a bltouch is mounted on the back of the tool head, you may have to tweak the `[bed_mesh], [screws_tilt_adjust], etc` for a different mount.

Add to printer.cfg:

```
sed -i '/\[include gcode_macro\.cfg\]/a \[include bltouch\.cfg\]' /usr/data/printer_data/config/printer.cfg
```

### CrTouch

I don't have a crtouch, thus I can't really provide any guidance or a sample config file at this time.

### Replacements for printer.cfg

TODO - make this scriptable!!!!

For microprobe, bltouch and crtouch, you must modify the `[stepper_z]` section.

Changes:

- Replace `endstop_pin: tmc2209_stepper_z:virtual_endstop` with `endstop_pin: probe:z_virtual_endstop` 
- disable the `position_endstop:` 

Do it like this:

```
sed -i 's/^endstop_pin: tmc2209_stepper_z:virtual_endstop.*/endstop_pin: probe:z_virtual_endstop/g' /usr/data/printer_data/config/printer.cfg
sed -i '/^position_endstop: 0/,/^$/d' /usr/data/printer_data/config/printer.cfg
```

### Fan Control Macros

After commenting out the gcode_macro.cfg and printer_params.cfg, we need to provide our own definition of the M106 and M107 fan controls, otherwise prints sent from a slicer won't turn the fans on and off at the right time or at the right speed, this is easy enough to do:

```
cp /usr/data/pellcorp/k1/fan_control.cfg /usr/data/printer_data/config
```

Add a printer.cfg

```
sed -i '/\[include gcode_macro\.cfg\]/a \[include fan_control\.cfg\]' /usr/data/printer_data/config/printer.cfg
```

## Custom Start, End and Cancel Print macros

Finally because we are not using the creality gcode, we need to provide START_PRINT, END_PRINT and CANCEL_PRINT macros, these will actually integrate with the macros already provided by fluidd, so they might look a bit odd.   Notice that by default these macros use Klipper built in adaptive mesh, so you may need to modify if you want to do something different.

```
cp /usr/data/pellcorp/k1/custom_gcode.cfg /usr/data/printer_data/config

```
Add to printer.cfg:

```
sed -i '/\[include gcode_macro\.cfg\]/a \[include custom_gcode\.cfg\]' /usr/data/printer_data/config/printer.cfg
```

### Power Cycle Printer

You need to power cycle the printer at this point, its really important to verify that the nozzle MCU is still working correctly, if you have any errors at this point, do NOT proceed any further, you need to get this step working flawlessly first.

**Source:** https://github.com/K1-Klipper/installer_script_k1_and_max?tab=readme-ov-file

### Errors

If you get this error:
![image](https://github.com/pellcorp/creality/assets/274990/53a669b3-7b35-4550-bfbb-28fa5347b661)

You have not disabled the prtouch2 section!

If you get this error:

![image](https://github.com/pellcorp/creality/assets/274990/e7b06c69-538d-429f-9989-0e5ab5beee84)

You have not disabled the `[bl24c16f]` section!

If you get this error:

![image](https://github.com/pellcorp/creality/assets/274990/d3509744-6976-4991-a7e3-6066a220befc)

It means the nozzle mcu was not updated correctly!  Check the log:

```
cat /tmp/mcu_update.log
```

This indicates the nozzle was not updated:

[2020-03-01 20:00:06] we should keep only one firmware file for noz0_120_G30 board!
[2020-03-01 20:00:06] startup app success

The error ended up being that there was an older nozzle bin file there that we needed to delete, this is a successful update:

```
[2020-03-01 20:00:06] noz0_version: noz0_120_G30-noz0_003_000
[2020-03-01 20:00:06] old version: noz0_120_G30-noz0_003_000, will update: /usr/share/klipper/fw/K1/noz0_120_G30-noz0_007_000.bin
[2020-03-01 20:00:13] fw_update success
```

### Warnings

If you get this warning:
![image](https://github.com/pellcorp/creality/assets/274990/d75f92e0-2cd7-4b19-afa8-7aec94a223fd)

Disable the `max_accel_to_decel` in the `[printer]` section.

## Disable a few more services

In addition to the services that installing guppy screen got rid of, its possible to get rid of a few more, so far I have got rid of:

```
mv /etc/init.d/S70cx_ai_middleware /usr/data/backup/S70cx_ai_middleware
mv /etc/init.d/S97webrtc /usr/data/backup/S97webrtc
mv /etc/init.d/S99mdns /usr/data/backup/S99mdns
```

## Moonraker Printer Notifications (pellcorp specific)

As a final step, I setup notifications using the notifier plugin:

```
/usr/data/pellcorp/k1/curl -s -L "https://raw.githubusercontent.com/pellcorp/printers/master/k1/install/notifier.conf" -o /usr/data/printer_data/config/notifier.conf
/usr/data/pellcorp/k1/curl -s -L "https://raw.githubusercontent.com/pellcorp/printers/master/k1/install/moonraker.secrets" -o /usr/data/printer_data/moonraker.secrets
```

I need to manually update the moonraker.secrets password manually and restart moonraker:

```
/etc/init.d/S56moonraker_service restart
```

# References

I have created a discord topic on this:
https://discord.com/channels/1154500511777693819/1237952020569260133

I have provided a guide for how I build my version fork of klipper:
https://github.com/pellcorp/klipper/wiki/Building-Klipper

# K1 Qemu 

I used my k1-qemu project to test my installer.sh script, makes it easier to 'factory reset' and test the basics 

https://github.com/pellcorp/k1-qemu

# Build Klipper 

https://github.com/pellcorp/klipper/wiki/Building-Klipper

# TODO 

There is a project https://github.com/cryoz/k1_mcu_flasher which reverse engineered the MCU Update method, I would like to
use this to replace the use of the mcu_updater service, so its a future todo to look at this.
