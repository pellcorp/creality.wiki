# THIS IS A DRAFT NOT READY FOR EXECUTION
# THIS IS A DRAFT NOT READY FOR EXECUTION
# THIS IS A DRAFT NOT READY FOR EXECUTION
# THIS IS A DRAFT NOT READY FOR EXECUTION

# What is this?

Instructions on setting up your K1 with a Microprobe (Blouch or Crtouch can work too), guppyscreen, latest klipper and no creality gcode!

**IMPORTANT:** If you wish to keep using the nozzle for levelling and z-offset, this is not the guide you are looking for!  This guide uses vanilla klipper and no prtouch code at all.

# Assumptions

I have made the assumption that you have a physically mounted Microprobe, Bltouch or CrTouch and connected it to the toolhead board with the right cable.

If you need more help with that, you can take a look at one of these guides:

- https://github.com/pellcorp/creality/wiki/BIQU-MicroProbe-v2
- https://github.com/pellcorp/creality/wiki/K1-Bltouch

I assume that you will factory reset your printer immediately before following this guide!!!!!!!!

# Precautions

If you have physically installed your probe already and its not mounted on the side, if the printer insists on doing homing at any point, its very likely you will crash your probe into the z screw at the back, this is very very bad, you can skip the first time setup that sometimes seems to be forced upon a factory reset, but other than that be sure you do NOT do any homing of the printer until after the installation is complete and the probe is configured.

At least for the case where a first time setup process may be forced after a factory reset, you can skip this with a USB key trick, as documented here:

https://guilouz.github.io/Creality-Helper-Script-Wiki/firmwares/install-and-update-rooted-firmware-k1/#skip-the-startup-self-check

# The Installation Steps

## Factory reset

A factory reset is a must

https://guilouz.github.io/Creality-Helper-Script-Wiki/firmwares/reset-factory-settings/

## Root the printer

Rooting the printer is not optional

https://guilouz.github.io/Creality-Helper-Script-Wiki/firmwares/install-and-update-rooted-firmware-k1/#enable-root-access

## Get my repo

A few config files, the moonraker-env.tar.gz and nginx.tar.gz are available in my repo, refer to the readme.md for where I got those files from.

```
git config --global http.sslVerify false
git clone https://github.com/pellcorp/creality.git /usr/data/pellcorp
mkdir -p /usr/data/backup
sync
```

## Install Moonraker

**IMPORTANT:** The moonraker.conf file references fluidd, klipper and fluidd-config in the update manager section,
so until those are all installed, moonraker may report errors!

```
git clone https://github.com/Arksine/moonraker /usr/data/moonraker
cp /usr/data/pellcorp/k1/S56moonraker_service /etc/init.d/
cp /usr/data/pellcorp/k1/moonraker.conf /usr/data/printer_data/config/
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
[include fluidd.cfg]
```

Need to configure fluidd via the _CLIENT_VARIABLE macro, like so:

```
[gcode_macro _CLIENT_VARIABLE]
variable_use_custom_pos  : True  ; use custom park coordinates for x,y [True/False] 
variable_custom_park_x   : 215.0 ; custom x position; value must be within your defined min and max of X
variable_custom_park_y   : 205.0  ; custom y position; value must be within your defined min and max of Y
variable_custom_park_dz   : 50.0   ; custom dz value; the value in mm to lift the nozzle when move to park position
variable_park_at_cancel   : True ; allow to move the toolhead to park while execute CANCEL_PRINT [True/False]
gcode:
```

## Start moonraker

Moonraker is ready to be started now, nginx can't be started until the creality services are stopped when guppyscreen is installed.

```
/etc/init.d/S56moonraker_service start
```

## Install Guppyscreen

The following command can be used to install guppyscreen, you will be prompted to Disable all Creality Services, make sure you say y!

![image](https://github.com/pellcorp/creality/assets/274990/83a329e0-7b51-4e18-bbfc-d607d795ad94)

```
sh -c "$(wget --no-check-certificate -qO - https://raw.githubusercontent.com/ballaswag/guppyscreen/main/installer.sh)"
```

**IMPORTANT:** Do NOT ignore errors from this installer, if it falls over, its possible it could brick your K1 if the ssh service for instance was not enabled!!!!

**Source:** https://github.com/ballaswag/guppyscreen?tab=readme-ov-file

## Start NGINX

```
/etc/init.d/S50nginx_service start
```

## Setup Probe

**Note:** If you restart klipper before installing vanilla klipper below, you will get this error:

```
{"code": "key335", "msg": "Option 'z_offset' in section 'probe' must be specified\n\nOnce the underlying issue is corrected, use the \"RESTART\"\ncommand to reload the config and restart the host software.\nPrinter is halted\n", "values": ["z_offset", "probe"]}
```

This is expected, it will go away when we install updated klipper next

### Microbrobe

The configuration assumes you are using this mount:
https://www.printables.com/model/867527-k1-biqu-microprobe-mount-remix

If you have a microprobe:

```
cp /usr/data/pellcorp/k1/microprobe.cfg /usr/data/printer_data/config/
```

Add a `[include microprobe.cfg]` in printer.cfg

**Note:** This configuration file assumes a microprobe is mounted on the side, you may have to tweak the `[bed_mesh], [screws_tilt_adjust], etc` for a different mount.

### Bltouch or Crtouch

The configuration assumes you are using this mount:
https://www.printables.com/model/666186-creality-k1-bltouch-adapter

If you have a bltouch or crtouch:

```
cp /usr/data/pellcorp/k1/bltouch.cfg /usr/data/printer_data/config/
```

**Note:** This configuration file assumes a bltouch is mounted on the back of the tool head, you may have to tweak the `[bed_mesh], [screws_tilt_adjust], etc` for a different mount.

Add a `[include bltouch.cfg]` in printer.cfg

### Removals for printer.cfg

For microprobe, bltouch and crtouch, you must remove the following sections:

- [mcu leveling_mcu]
- [prtouch_v2]
- [bedmesh]

### Replacements for printer.cfg

For microprobe, bltouch and crtouch, you must modify the `[stepper_z]` section.

Changes:

- Replace `endstop_pin: tmc2209_stepper_z:virtual_endstop` with `endstop_pin: probe:z_virtual_endstop` 
- disable the `position_endstop:` 

It should look like this:

```
[stepper_z]
step_pin: PB6
dir_pin: !PB5
enable_pin: !PC3
microsteps: 16
rotation_distance:8
gear_ratio: 64:20
endstop_pin: probe:z_virtual_endstop
position_max: 255
position_min: -5
```

## Remove Creality Gcode

Now we get to the fun part, getting rid of creality gcode!

This is very easy to do, you just have to comment out or remove the following includes:

```
#[include gcode_macro.cfg]
#[include printer_params.cfg]
```

### Fan Control Macros

After commenting out the gcode_macro.cfg and printer_params.cfg, we need to provide our own definition of the M106 and M107 fan controls, otherwise prints sent from a slicer won't turn the fans on and off at the right time or at the right speed, this is easy enough to do:

```
cp /usr/data/pellcorp/k1/fan_control.cfg /usr/data/printer_data/config
```

Add a `[include fan_control.cfg]` to printer.cfg

## Custom Start, End and Cancel Print macros

Finally because we are not using the creality gcode, we need to provide START_PRINT, END_PRINT and CANCEL_PRINT macros, these will actually integrate with the macros already provided by fluidd, so they might look a bit odd.   Notice that by default these macros use Klipper built in adaptive mesh, so you may need to modify if you want to do something different.

```
cp /usr/data/pellcorp/k1/custom_gcode.cfg /usr/data/printer_data/config
```
Add a `[include custom_gcode.cfg]` to printer.cfg

## Install Vanilla Klipper

I have a fork of klipper which is kept up to date with upstream, plus it has a mcu.py fix for a timeout and has the latest firmware files copied from https://github.com/K1-Klipper/klipper/tree/master/fw/K1.

The following command will install updated klipper:

```
git clone https://github.com/pellcorp/klipper.git /usr/data/klipper
cd /usr/data/klipper
git switch jp_k1_klipper
mv /usr/share/klipper /usr/data/backup/
mv /usr/data/printer_data/config/sensorless.cfg /usr/data/backup/
ln -s /usr/data/klipper /usr/share/
cp /usr/data/pellcorp/k1/sensorless.cfg /usr/data/printer_data/config/
mv /etc/init.d/S55klipper_service /usr/data/backup/
cp /usr/data/pellcorp/k1/S55klipper_service /etc/init.d/
ln -sf /usr/data/guppyscreen/k1_mods/guppy_module_loader.py /usr/data/klipper/klippy/extras/guppy_module_loader.py
ln -sf /usr/data/guppyscreen/k1_mods/guppy_config_helper.py /usr/data/klipper/klippy/extras/guppy_config_helper.py
ln -sf /usr/data/guppyscreen/k1_mods/tmcstatus.py /usr/data/klipper/klippy/extras/tmcstatus.py
cp /usr/data/guppyscreen/k1_mods/gcode_shell_command.py /usr/data/klipper/klippy/extras/gcode_shell_command.py
cp /usr/data/guppyscreen/k1_mods/calibrate_shaper_config.py /usr/data/klipper/klippy/extras/calibrate_shaper_config.py
/usr/share/klippy-env/bin/python3 -m compileall /usr/data/klipper/klippy
sync
```

**NOTE:** The commands above guppy related are because guppy copies stuff into klipper and we installed guppyscreen before
updating klipper, so we need to copy or soft link those files again.

**IMPORTANT:** You need to power cycle the printer at this point, its really important to verify that the nozzle MCU is still working correctly, refresh fluidd and make sure there are no errors, if you have any errors at this point, do NOT proceed any further, you need to get this step working flawlessly first.

After the power cycle you can confirm that the firmware was updated to the nozzle correctly, you need to:

```
cat /tmp/mcu_update.log
```

It should show a final line of "Fw update success!"

Not sure if this is relevant after the first time you install the updated klipper firmware as the nozzle will already be up to date, honestly the best way to tell if the firmware is up to date, is if there are no errors from moonraker!

**Source:** https://github.com/K1-Klipper/installer_script_k1_and_max?tab=readme-ov-file

### Printer.cfg change

You need to disable the `square_corner_max_velocity` setting in the `[printer]` section.

You must disable the following sections:

- [bl24c16f]

### Errors

If you get this error:
![image](https://github.com/pellcorp/creality/assets/274990/53a669b3-7b35-4550-bfbb-28fa5347b661)

You have not disabled the prtouch2 section!

If you get this error:

![image](https://github.com/pellcorp/creality/assets/274990/e7b06c69-538d-429f-9989-0e5ab5beee84)

You have not disabled the `[bl24c16f]` section!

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

I am sure there are a few more than can be disabled.
