**I AM NOT RESPONSIBLE FOR DAMAGE TO YOUR PRINTER - INSTALLING CUSTOM FIRMWARE IS A RISK**

# What is this?

Instructions on setting up your K1, K1c or K1 Max with a Microprobe, Blouch, Crtouch or Cartographer, Fluidd, Mainsail, KAMP, Guppyscreen, Entware and up to date Klipper and no creality gcode!

# Is this for me?

- This guide is for anyone who wants to use a Microprobe, Bltouch, Crtouch or Cartographer with their K1, K1C or K1 Max and use latest klipper and no Creality Gcode.

- If you wish to keep using the nozzle for levelling and z-offset, this is not the guide you are looking for!

- If you want to use your strain guages but not prtouch, then check this out instead:
https://github.com/cryoz/K1_tenso_manual/blob/main/README_ENG.md

- If you wish to use the Guilouz Helper script, this guide is not the guide you are looking for!   The Guilouz Helper and Creality scripts for Mainsail and Fluid are **not** compatible with this project.

# Assumptions

This guide assumes you have a K1, K1C or K1 Max.

I have made the assumption that you have a physically mounted Microprobe, Bltouch, CrTouch or Cartographer and connected to your K1 with the right cable.

If you need more help with that, you can take a look at one of these guides:

- https://github.com/pellcorp/creality/wiki/BIQU-MicroProbe-v2
- https://github.com/pellcorp/creality/wiki/K1-Bltouch

## Probes

This process assumes you are using one of the following probes for levelling:

- Microprobe
- Bltouch
- CrTouch
- Cartographer

It is assumed that you will use something like the [Paper Test Method](https://www.klipper3d.org/Bed_Level.html#the-paper-test) for manual z-offset calibration.

Some assumptions have been made in the default configuration, and I have listed the models I assumed you would use to mount the probe.

### Microprobe

The configuration assumes you are using this mount: https://www.printables.com/model/867527-k1-biqu-microprobe-mount-remix

**IMPORTANT:** The default microprobe.cfg assumes a V2 microprobe so a post install changes will be required for a V1.

Have a look at the microprobe.cfg after the install has finished and have a look at the commented V1 pin config.

### Bltouch

The configuration assumes you are using this mount: https://www.printables.com/model/666186-creality-k1-bltouch-adapter

**Note:** The configuration file assumes a bltouch is mounted on the back of the tool head, you **will** have to tweak the `bltouch.cfg` `[bed_mesh], [screws_tilt_adjust], etc` for a different mount.

### CrTouch

I don't have a crtouch, thus I can't provide any guidance or a sample config file at this time.

### Cartographer

The configuration assumes you are using the D3vil Design mount, models for which can be found here:
https://github.com/pellcorp/creality/tree/main/guide/model

Follow the [Assembly Manual](https://docs.google.com/document/d/1iOOGeqHqNmlJenYUOr2cGRdccpGq-NLx-ezH2wCMzag/edit?usp=sharing)

## Slicer Settings

There is an assumption that you are using a slicer like OrcaSlicer and Machine G-code like:

**Machine start G-code**
```
M104 S0 ; Stops OrcaSlicer from sending temp waits separately
M140 S0
START_PRINT EXTRUDER_TEMP=[nozzle_temperature_initial_layer] BED_TEMP=[bed_temperature_initial_layer_single]
```

**Machine end G-code**
```
END_PRINT
```

**WARNING:** If you have used a cartographer with k1-klipper, please note that the `print_start` macro specified in their docs **is not supported** by this project.   You **must** change your Slicer Start Print Machine G-Code as above!!!

# Installation

There is now an installation script to do all following steps:

- Disable creality services
- Install Emergency Factory Reset feature
- Install Entware and Enable SFTP / SCP
- Replace Creality cam_app and old mjpg_streamer with entware mjpg_streamer
- Install Moonraker
- Install Nginx
- Install Fluidd and Fluidd Config
- Install Mainsail
- Install KAMP
- Install Vanilla Klipper
- Install Guppyscreen
- Setup Microprobe, Bltouch or Cartographer

## Root the printer

You need root access, if you are not already root, then follow this guide
https://guilouz.github.io/Creality-Helper-Script-Wiki/firmwares/install-and-update-rooted-firmware-k1/#enable-root-access

## Factory Reset 

You **must** do a factory reset before running the installer.sh.   Follow these steps to do a factory reset, which retains root access and skips the startup calibration checks:

```
wget --no-check-certificate  https://raw.githubusercontent.com/pellcorp/creality/main/k1/services/S58factoryreset
chmod +x S58factoryreset
./S58factoryreset reset
```

If you factory reset your printer after using this project, the creality stock screen will most likely show a 3002 error.  This is perfectly normal, it just means that the firmware flashed to the Nozzle, Bed and MCU is too new.  If you wish to return to stock and/or Guilouz helper, just physically restart the printer a second time and the error will go away.  If you are going to reinstall this project, you do not need to do anything, we will be replacing the stock screen with guppyscreen soon enough.

![error3002.png](image/error3002.png)

## Installer

```
git config --global http.sslVerify false
git clone https://github.com/pellcorp/creality.git /usr/data/pellcorp
sync
```

<details>
<summary>RPC Timeouts, try SSH Git Clone</summary>
<pre>
mkdir -p /root/.ssh
echo 'dbclient -y -i ~/.ssh/pellcorp-identity $*' > /root/.git-ssh.sh
chmod 777 /root/.git-ssh.sh
wget --no-check-certificate "https://raw.githubusercontent.com/pellcorp/creality/main/k1/ssh/pellcorp-identity" -O /root/.ssh/pellcorp-identity
export GIT_SSH=$HOME/.git-ssh.sh
git clone git@github.com:pellcorp/creality.git /usr/data/pellcorp
cd /usr/data/pellcorp && git remote set-url origin https://github.com/pellcorp/creality.git && cd
</pre>
</details>

To run the script, you must specify the probe you want to use.

### Microprobe

```
/usr/data/pellcorp/k1/installer.sh microprobe
```

### Bltouch 

```
/usr/data/pellcorp/k1/installer.sh bltouch
```

### Cartographer

```
/usr/data/pellcorp/k1/installer.sh cartographer
```

## Configuration Overrides

If you have a specially customised K1, such as a booty gantry or something else different from the default that Simple AF does not specifically cater for.

You can define a `/usr/data/pellcorp-overrides.cfg` which will apply overrides to **any ini style** config files, you can also create a
`/usr/data/pellcorp-overrides` directory instead of the single .cfg file and have individual files in that directory for each configuration file you want to override.

<details>
<summary>Example /usr/data/pellcorp-overrides.cfg</summary>
<pre>
-- printer.cfg
[stepper_x]
rotation_distance: 40
position_endstop: 304
position_min: 0.5
position_max: 304

[tmc2209 stepper_x]
interpolate: False
run_current:1.4

[stepper_y]
rotation_distance: 40
position_max: 284

[tmc2209 stepper_y]
interpolate: False
run_current: 1.4

[extruder]
rotation_distance: 4.637

[tmc2209 extruder]
run_current: 0.7

[heater_bed]
sensor_type: Generic 3950

-- fan_control.cfg
[output_pin Bento_Air_Scrubbers]
pin: PA0
pwm: True
cycle_time: 0.0100
hardware_pwm: false
value: 0.00
scale: 255
shutdown_value: 0.0

[output_pin bed_fans]
pin: PB2
pwm: True
cycle_time: 0.0100
hardware_pwm: false
value: 0.00
scale: 255
shutdown_value: 0.0

[controller_fan mcu]
__action__: DELETED
</pre>
</details>

Or alternatively individual files:

<details>
<summary>/usr/data/pellcorp-overrides/printer.cfg</summary>
<pre>
[stepper_x]
rotation_distance: 40
position_endstop: 304
position_min: 0.5
position_max: 304

[tmc2209 stepper_x]
interpolate: False
run_current:1.4

[stepper_y]
rotation_distance: 40
position_max: 284

[tmc2209 stepper_y]
interpolate: False
run_current: 1.4

[extruder]
rotation_distance: 4.637

[tmc2209 extruder]
run_current: 0.7

[heater_bed]
sensor_type: Generic 3950
</details>

<details>
<summary>/usr/data/pellcorp-overrides/fan_control.cfg</summary>
<pre>
[output_pin Bento_Air_Scrubbers]
pin: PA0
pwm: True
cycle_time: 0.0100
hardware_pwm: false
value: 0.00
scale: 255
shutdown_value: 0.0

[output_pin bed_fans]
pin: PB2
pwm: True
cycle_time: 0.0100
hardware_pwm: false
value: 0.00
scale: 255
shutdown_value: 0.0

[controller_fan mcu]
__action__: DELETED
</pre>
</details>

The basic format is to specify the file you want to target in the `/usr/data/printer_data/config` directory as:

```
-- configfile.ext
[section name]
key: value
key2: value

[section2 name]
key: value
key2: value
```

Where `configfile.ext`, might be `printer.cfg`, `fan_control.cfg`, `cartographer.cfg`, and so on, any .cfg or .conf
file in the `/usr/data/printer_data/config` directory.   

**IMPORTANT:** It is not possible to manipulate json files or any files that are not stored in the `/usr/data/printer_data/config` directory, for instance moonraker.secrets and moonraker.asvc files cannot be modified!

**IMPORTANT:** You can specify each config file only once, the `--` and config file name must not have any path specified and it must have exactly one space after `--` for the parser to work.

The installer will backup the target config file to `/usr/data/printer_data/config/configfile.ext.override.bkp` before applying the overrides.

### Delete a Section

To delete a section to specify the special `__action__: DELETED` entry under the section name such as:

```
[section name]
__action__: DELETED
```

### Delete a Section Value 

If you want to delete a value in a section you specify the special `__DELETED__` value, so for example to delete `homing_retract_dist` from the `[stepper_z]` section:

```
[stepper_z]
homing_retract_dist: __DELETED__
```

### Add or Replace Section Value

To add or replace an existing value in a section, just specify the new value, the installer will correctly add or replace it.

## Installer Errors

### RPC failed; curl 18 transfer closed

You might get this error:

```
error: RPC failed; curl 18 transfer closed with outstanding read data remaining
fatal: the remote end hung up unexpectedly
fatal: early EOF
fatal: index-pack failed
```

Just rerun the installer.sh script (with the same probe argument), it will start from the stage that failed (most of the time this
will be the Installing Klipper stage!)

### Firmware busy! Please shutdown Klipper and then retry.

If you see this restarting klipper ignore it, it just means you need to power cycle the printer.

### Power Cycle Printer

After the installation finishes, you do need to power cycle the printer to make sure that the Nozzle, Bed and Mcu firmware are updated.   Once the printer has been power cycled you verify the firmware has been updated by checking the `/tmp/mcu_update.log`, specfically you are looking for these lines:

```
[2020-03-01 20:00:05] old version: mcu0_120_G32-mcu0_004_000, will update: /usr/data/pellcorp/k1/fw/K1/mcu0_120_G32-mcu0_005_000.bin
[2020-03-01 20:00:10] fw_update success
[2020-03-01 20:00:10] old version: bed0_110_G21-bed0_004_000, will update: /usr/data/pellcorp/k1/fw/K1/bed0_110_G21-bed0_005_000.bin
[2020-03-01 20:00:15] fw_update success
[2020-03-01 20:00:15] old version: noz0_120_G30-noz0_003_000, will update: /usr/data/pellcorp/k1/fw/K1/noz0_120_G30-noz0_008_000.bin
[2020-03-01 20:00:20] fw_update success
```

### Cartographer Serial Device configuration

You may have to update the cartographer.cfg with the correct cartographer serial device address.   If the installer was not able to determine the correct serial device, you will see a warning in the installer in that case: `WARNING: There does not seem to be a cartographer attached - skipping auto configuration`

Open the `cartographer.cfg` in fluidd or mainsail and edit it there if needed.

Find the serial device for the cartographer, from the command line:
```
ls /dev/serial/by-id/usb-Cartographer*
```

Then replace the line from `cartographer.cfg`:

```
serial:/dev/serial/by-id/XXX   # change this line to have your cartographer id.
```

So it should then look something like:

```
serial: /dev/serial/by-id/usb-Cartographer_614e_160020001343303856303820-if00
```

Restart klipper if you had to change the `serial` entry.


# Post Installation

**Note:** After you have restarted your printer, fluidd will be available so you can do most of the remaining configuration from your browser.

## Cartographer

**IMPORTANT:** Please make sure that the stepper_z section has the `endstop_pin` value set to `probe:z_virtual_endstop`!  If you have inadvertently made a change to the `printer.cfg` after running the installer and somehow changed this value to something else, your probe will not trigger and your bed will experience the nozzle up close and personal, as in it will try to dig a hole into the bed.

### Troubleshooting

https://docs.cartographer3d.com/cartographer-probe/troubleshooting

### Booty Gantry Bed Mesh changes

If you are using the booty gantry and gantry mount, you will need to adjust the bed mesh configuration in the `cartographer-k1.cfg` or `cartographer-k1m.cfg`, which you can find in the files section of Fluidd.

### Calibration

1. Move your bed plate 2-3 mm away from the nozzle 
2. On the homescreen of your web UIX, press the **`CARTO_CALIBRATE`** macro and wait for the Z offset wizard to pop up.
Follow the [Paper Test Method](https://www.klipper3d.org/Bed_Level.html#the-paper-test)
Upon completion *`SAVE_CONFIG`*

### IMPORTANT SAFETY CHECK

While your motors are disabled, manually move the bed away from the nozzle (at least a fist away) and type into klipper’s console: **`M119`**.

If your Z endstop is “OPEN” you are safe to continue however if it is “TRIGGERED” re-do step 2 or begin troubleshooting.

3. If you have verified that your Z endstop is functioning correctly, please home all. If the nozzle crashes please e-stop the printer and re-try from step 1.
4. You may now run **`CARTO_BED_MESH`** to produce your first mesh! Save this one complete, make any tramming adjustments you require to make the bed flat. It is expected you will have up to 1.4mm variance from PRTouch as there is a known issue with their mesh accuracy.
5. Once you have your first bed mesh you will need to change your machine settings in your slicer Start G-Code to the following:

``` gcode
M104 S0 ; Stops OrcaSlicer from sending temp waits separately
M140 S0
START_PRINT EXTRUDER_TEMP=[nozzle_temperature_initial_layer] BED_TEMP=[bed_temperature_initial_layer_single]
```

**Source:** https://github.com/K1-Klipper/cartographer-klipper/blob/master/README.md

## Tuning

At least PID tuning (bed and extruder) and input shaping is required for acceptable printing.  If you try and print after running the installer.sh and a power cycle but before any calibration you will most likely have horrendous quality, the worst you have ever seen on the k1.   After PID tuning and input shaping you should see the same kind of quality as you get with stock k1 + input shaper fix.

### Pid Tuning

https://www.klipper3d.org/Config_checks.html?h=pid#calibrate-pid-settings

For example you might run these:

```
PID_CALIBRATE HEATER=extruder TARGET=230
PID_CALIBRATE HEATER=heater_bed TARGET=60
```

### Input Shaping

There is no default configuration for input shaping so its basically disabled out of the box.

You can use the `SHAPER_CALIBRATE` macro to run input shaping, just be sure to `SAVE CONFIG` at the end, to choose the automatically selected shaper config, be aware though that the shaper chosen might be suboptimal due to a slight different in vibrations between two options, so you should probably review the output and potentially choose an alternative if it gives you higher recommended max acceleration for minimal increase in vibration

### Other Calibrations

https://github.com/SoftFever/OrcaSlicer/wiki/Calibration

Note the default value for pressure advance is set to: `0.04`

## Z Offset calibration

For the microprobe and bltouch a default z-offset is configured, but its a good idea to do a probe calibration, I suggest doing this calibration after heating the nozzle to your normal temp or you can just adjust your z-offset while printing a test print.

# KAMP Configuration

This is pure KAMP, this is not Guilouz KAMP, so its configured just like KAMP on any Klipper printer!

By default the installer uses the KAMP LINE_PURGE and SMART_PARK macros in START_PRINT, but we use the 
Klipper built in adaptive mesh feature.

## Enable KAMP Adaptive Mesh 

If you want to use KAMP adaptive mesh instead of klipper adaptive mesh

In your START_PRINT macro (so either in the custom_gcode.cfg or wherever you have defined your START_PRINT macro)

Disable this line:
```
BED_MESH_CALIBRATE ADAPTIVE=1 ADAPTIVE_MARGIN=5
```

Enable this line:
```
BED_MESH_CALIBRATE	
```

In the `KAMP_Settings.cfg' file you need to enable this line:

```
[include ./KAMP/Adaptive_Meshing.cfg]
```

Then restart Klipper (you can just do this from Fluidd or Mainsail)

**Source:** https://github.com/kyleisah/Klipper-Adaptive-Meshing-Purging

# Updating and Reinstalling

There is now basic support for updating or reinstalling an existing installation without needing a factory reset.   This cannot be used
to update a printer which runs the helper-script or creality fluidd or mainsail scripts!!!

## Updating my repo

First of all you need to upgrade the [pellcorp/creality](https://github.com/pellcorp/creality/) repo, you can do this like so:

```
/usr/data/pellcorp/k1/installer.sh --update-repo
```

**Note:** You can do this step from moonraker now as well in the Update Software section of Fluidd or Mainsail.

### Old Repo Update

If instead of new changes from git you get a message which looks like this:

```
/usr/data/nginx/sbin/nginx is already running

Please power cycle your printer to activate updated klipper and perform any nozzle firmware update!
```
You have a very old version of the pellcorp/creality repo and need to update it manually first, like so:

```
cd /usr/data/pellcorp && git pull && cd
```

## Install Mode

The default 'install' mode will run the install for each step that has not previously been successfully completed.  The installer keeps track of what steps have been completed by writing to the `/usr/data/pellcorp.done` file.

This mode is also handy if for some reason a section failed, say due to a git timeout, you can just rerun the installer and it will start from the step it failed.

## Update Mode

This mode will install new features but also update existing features as required and restart services as required.

So you would trigger an update like this:

```
/usr/data/pellcorp/k1/installer.sh --update
```

**Note:** An update will automatically determine what probe you are using and perform the update as though you had specified a probe argument.   You can force an update with a different probe (for instance from a microprobe to a cartographer), by passing the probe as an argument.

### Configuration updated

The `KAMP_Settings.cfg` is updated to enable LINE_PURGE and SMART_PARK.

The printer.cfg will be modified if new features have been added that require changes to the printer.cfg file, this would normally be existing sections being removed, because they are redefined and expanded somewhere else.  For example the `virtual_sdcard` section will be removed 
from the printer.cfg because its already defined in the fluidd client.cfg file, but there are many other examples of this.

The printer.cfg file is backed up to printer.cfg.bkp whenever the installer.sh script is run, but it will happily override
a previous backup of the printer.cfg.bkp file, so be aware of that.

### Configuration overridden

For `/usr/data/printer_data/`:
- moonraker.asvc

For `/usr/data/printer_data/config/`:
- moonraker.conf
- fan_control.cfg
- custom_gcode.cfg
- sensorless.cfg
- GuppyScreen/*
- GuppyScreen/scripts/*

For `/etc/init.d`:
- S13mcu_update
- S50dropbear
- S50nginx_service
- S55klipper_service
- S56moonraker_service
- S58factoryreset

These directories (and sub-directories) are entirely replaced:
- /usr/data/nginx/
- /usr/data/moonraker-env/

## Reinstall Mode

This mode deletes the `/usr/data/pellcorp.done` file and initiates a re-installation, and restarts of services that need it.

So you would trigger an reinstall like this:

```
/usr/data/pellcorp/k1/installer.sh --reinstall
```

**Note:** An reinstall will automatically determine what probe you are using and perform the reinstall as though you had specified a probe argument.   You can force a reinstall with a different probe (for instance from a microprobe to a cartographer), by passing the probe as an argument.

### Additional configuration overridden for an reinstall

So all the files overridden for an update plus the following:

For `/usr/data/printer_data/config/`:
- KAMP_Settings.cfg
- webcam.conf
- bltouch.cfg
- bltouch-k1.cfg
- bltouch-k1m.cfg
- microprobe.cfg
- microprobe-k1.cfg
- microprobe-k1m.cfg
- cartographer.cfg
- cartographer-k1.cfg
- cartographer-k1m.cfg

These directories (and sub-directories) are entirely replaced:
- /usr/data/nginx/
- /usr/data/klipper/
- /usr/data/fluidd/
- /usr/data/mainsail/
- /usr/data/moonraker/
- /usr/data/KAMP/

### Moonraker Database

For a reinstall the moonraker database is automatically backed up and restored.  There is currently no way to avoid this, so if you want to have a new moonraker database, just delete it before you run the reinstall.

For example:
```
rm -rf /usr/data/printer_data/database/
/usr/data/pellcorp/k1/installer.sh --reinstall
```

# References

I have created a discord topic on this:
https://discord.com/channels/1154500511777693819/1237952020569260133

# K1 Qemu 

I used my k1-qemu project to test my installer.sh script, makes it easier to 'factory reset' and test the basics 

https://github.com/pellcorp/k1-qemu

# Pellcorp Klipper

The fork of klipper I have is as close to upstream as possible, it has the absolute minimum of changes to support running on a K1.

I have provided a guide for how I build my version fork of klipper:
https://github.com/pellcorp/klipper/wiki/Building-Klipper

# Emergency Factory Reset

If the worst happens and you somehow get locked out (for instance for whatever reason the dropbear ssh session does not start or wifi config gets all screwy, it is possible to trigger a emergency factory reset.

It is very easy, you just need to create a empty file called `emergency_factory_reset` on a USB key and make sure the USB key is plugged in, then power cycle the printer, this will initiate a factory reset.

**IMPORTANT:** This factory reset method will rename the `emergency_factory_reset` to `emergency_factory_reset.old` to avoid a boot loop, so if you need to use this method again you will need to rename the file.

**IMPORTANT:** This factory reset method will remove the special service file `/etc/init.d/S58factoryreset` from the k1 so you won't be able to use it to recover a k1 unless the installer is run again.

**Note:** This method does not reset wifi or root access
