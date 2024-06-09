**I WILL NOT BE HELD RESPONSIBLE IF YOU BRICK YOUR PRINTER - INSTALLING CUSTOM FIRMWARE IS A RISK**

# What is this?

Instructions on setting up your K1 with a Microprobe, Blouch, Crtouch or Cartographer **Coming Soon**, Fluidd, Mainsail, KAMP, Guppyscreen, Entware and up to date Klipper and no creality gcode!

# Is this for me?

- This guide is for anyone who wants to use a Microprobe, Bltouch, Crtouch or Cartographer **Coming Soon** with their K1, and use latest klipper and no Creality Gcode.

- If you wish to keep using the nozzle for levelling and z-offset, this is not the guide you are looking for!

- If you want to use your strain guages but not prtouch, then check this out instead:
https://github.com/cryoz/K1_tenso_manual/blob/main/README_ENG.md

- If you wish to use the Guilouz Helper script, this guide is not the guide you are looking for!   The Guilouz Helper and Creality scripts for Mainsail and Fluid are **not** compatible with this project.

# MCU Firmware updates 

It is important to know that the installer will cause the firmware on your nozzle, bed and levelling MCUs to be updated to a later version.  If you decide to factory reset to go back to stock or the Guilouz Helper script you will have a 3002 error initially due to this incompatible firmware, just power cycle your printer once more and the error should go away, as the stock firmware will reinstall the older MCUs firmware!

# Assumptions

This guide assumes you have a K1, K1C or K1 Max.

Current there will be some post installation fixes (microprobe or bltouch config only) required for the K1 Max.

I have made the assumption that you have a physically mounted Microprobe, Bltouch, CrTouch or Cartographer **Coming Soon** and connected to your K1 with the right cable.

If you need more help with that, you can take a look at one of these guides:

- https://github.com/pellcorp/creality/wiki/BIQU-MicroProbe-v2
- https://github.com/pellcorp/creality/wiki/K1-Bltouch

## Probes

This process assumes you are using one of the following probes for levelling:

- Microprobe
- Bltouch
- CrTouch
- Cartographer **Coming Soon** 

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

### Cartographer **COMING SOON**

The configuration assumes you are using this mount: https://makerworld.com/en/models/200689

Follow the [Assembly Manual](https://docs.google.com/document/d/1iOOGeqHqNmlJenYUOr2cGRdccpGq-NLx-ezH2wCMzag/edit?usp=sharing)

## Slicer Settings

There is an assumption that you be using a slicer like Orca Slicer and Machine start print G-code like:

![image](https://github.com/pellcorp/creality/assets/274990/8d66736d-1421-4438-ac53-f2ee271af461)

![image](https://github.com/pellcorp/creality/assets/274990/557edc46-fc4e-4183-9577-00d1ef2db2d7)

# Emergency Factory Reset

If the worst happens and you somehow get locked out (for instance for whatever reason the dropbear ssh session does not start or wifi config gets all screwy, it is possible to trigger a emergency factory reset.

It is very easy, you just need to create a empty file called `emergency_factory_reset` on a USB key and make sure the USB key is plugged in, then power cycle the printer, this will initiate a factory reset.

**IMPORTANT:** This factory reset method will rename the `emergency_factory_reset` to `emergency_factory_reset.old` to avoid a boot loop, so if you need to use this method again you will need to rename the file.

**IMPORTANT:** This factory reset method will remove the special service file `/etc/init.d/S58factoryreset` from the k1 so you won't be able to use it to recover a k1 unless the installer is run again.

**Note:** This method does not reset wifi or root access

# USB key plugged in with debugmode_JumpSelftest

To skip the start up checks you will be asked to go through if you do the factory reset via the **Restore to default** option from k1 display screen system menu!

**IMPORTANT:** This is essential if you have a probe mounted on the back, to avoid any homing that would damage your probe or print head!!!

### Easy Method

Just make sure there is an empty file called `debugmode_JumpSelftest` on the USB key.

You can even do it from the cli of the k1 like so:

```
touch /tmp/udisk/sda1/debugmode_JumpSelftest
```

**Source:** https://guilouz.github.io/Creality-Helper-Script-Wiki/firmwares/install-and-update-rooted-firmware-k1/#skip-the-startup-self-check

# Root the printer

If you are using my image, your printer is already rooted, otherwise follow this guide:
https://guilouz.github.io/Creality-Helper-Script-Wiki/firmwares/install-and-update-rooted-firmware-k1/#enable-root-access

## Factory Reset 

You **must** do a factory reset before running the installer.sh.   

If you are running this from a stock printer, you must use this method:

```
echo "all" | nc -U /var/run/wipe.sock
```

This method will reset wifi credentials and root access.

If you are factory resetting after running my installer, you can use the following method, which will not remove root access or reset your wifi credentials:

```
/etc/init.d/S58factoryreset reset
```

**NOTE:** Using this factory reset method may produce a 3002 error on the screen, this is because one or more of the MCU firmware is too new, just physically restart the printer a second time and the error will go away.  If you are going to rerun the installer.sh don't bother as we don't need the screen anyway as we are about to install guppy screen.

![error3002.png](image/error3002.png)

# Installation

There is now an installation script to do all following steps:

- Disable creality services
- Install Emergency Factory Reset feature
- Install Entware and Enable SFTP / SCP
- Replace Creality cam_app and old mjpg_streamer with entware mjpg_streamer
- Install Moonraker
- Install Nginx
- Install Fluidd and Fluidd Config
- Install Mainsail and Mainsail Config
- Install KAMP
- Install Vanilla Klipper
- Install Guppyscreen
- Setup Microprobe, Bltouch or Cartographer **COMING SOON**

## Installer

```
git config --global http.sslVerify false
git clone https://github.com/pellcorp/creality.git /usr/data/pellcorp
sync
```

You can run the script:

```
/usr/data/pellcorp/k1/installer.sh
```

### Bltouch 

By default with no arguments, the installer.sh will setup for a microprobe, if you have a bltouch or cartographer pass an argument to the installer.sh script as `bltouch` or `cartographer`, so you would run:

```
/usr/data/pellcorp/k1/installer.sh bltouch
```

### Cartographer

Or for the cartographer:

```
/usr/data/pellcorp/k1/installer.sh cartographer
```

## This script is supported for the K1 and K1C and K1M (some manual steps may be required for K1M)

This has official support for the K1, K1C and K1M, but unfortunately at this point the probe configuration for a K1M
may be incomplete and there may be some post install manual steps required!

## Dreaded error: RPC failed

You might get this error:

```
error: RPC failed; curl 18 transfer closed with outstanding read data remaining
fatal: the remote end hung up unexpectedly
fatal: early EOF
fatal: index-pack failed
```

Just rerun the installer.sh script in this case it saves its last successful stage as it goes and will start from the stage that failed.

## Power Cycle Printer

You need to power cycle the printer at this point, its really important to verify that the nozzle MCU is still working correctly

```
cat /tmp/mcu_update.log
```
This is a successful update:

```
root@K1-2EDB /root [#] cat /tmp/mcu_update.log 
[2020-03-01 20:00:05] handshake /dev/ttyS7 success
[2020-03-01 20:00:05] mcu0 ready
[2020-03-01 20:00:05] handshake /dev/ttyS9 success
[2020-03-01 20:00:05] bed0 ready
[2020-03-01 20:00:05] handshake /dev/ttyS1 success
[2020-03-01 20:00:05] noz0 ready
[2020-03-01 20:00:05] get_version mcu0_120_G32-mcu0_004_000
[2020-03-01 20:00:05] mcu0_version: mcu0_120_G32-mcu0_004_000
[2020-03-01 20:00:05] old version: mcu0_120_G32-mcu0_004_000, will update: /usr/data/pellcorp/k1/fw/K1/mcu0_120_G32-mcu0_005_000.bin
[2020-03-01 20:00:10] fw_update success
[2020-03-01 20:00:10] get_version bed0_110_G21-bed0_004_000
[2020-03-01 20:00:10] bed0_version: bed0_110_G21-bed0_004_000
[2020-03-01 20:00:10] old version: bed0_110_G21-bed0_004_000, will update: /usr/data/pellcorp/k1/fw/K1/bed0_110_G21-bed0_005_000.bin
[2020-03-01 20:00:15] fw_update success
[2020-03-01 20:00:15] get_version noz0_120_G30-noz0_003_000
[2020-03-01 20:00:15] noz0_version: noz0_120_G30-noz0_003_000
[2020-03-01 20:00:15] old version: noz0_120_G30-noz0_003_000, will update: /usr/data/pellcorp/k1/fw/K1/noz0_120_G30-noz0_008_000.bin
[2020-03-01 20:00:20] fw_update success
```

**Source:** https://github.com/K1-Klipper/installer_script_k1_and_max?tab=readme-ov-file

# KAMP Configuration

This is pure KAMP, this is not Guilouz KAMP, so its configured just like KAMP on any Klipper printer!

By default the installer makes the LINE_PURGE and SMART_PARK macros available from KAMP, but we use the 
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
#BED_MESH_CALIBRATE	
```

In the `KAMP_Settings.cfg' file you need to enable this line:

```
[include ./KAMP/Adaptive_Meshing.cfg]
```

Then restart Klipper (you can just do this from Fluidd or Mainsail)

**Source:** https://github.com/kyleisah/Klipper-Adaptive-Meshing-Purging

# Updating

There is now basic support for updating or reinstalling an existing installation without needing a factory reset.   This cannot be used
to update a printer which runs the helper-script or creality fluidd or mainsail scripts!!!

## Updating my repo

First of all you need to upgrade the [pellcorp/creality](https://github.com/pellcorp/creality/) repo, you can do this like so:

```
/usr/data/pellcorp/k1/installer.sh --update-repo
```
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

### Configuration overridden for an update

For `/usr/data/printer_data/`:
- moonraker.asvc

For `/usr/data/printer_data/config/`:
- moonraker.conf
- fan_control.cfg
- custom_gcode.cfg
- sensorless.cfg
- fluidd.cfg
- mainsail.cfg
- GuppyScreen/*
- GuppyScreen/scripts/*

For `/etc/init.d`:
- S13mcu_update
- S50dropbear
- S50nginx_service
- S55klipper_service
- S56moonraker_service
- S58factoryreset

**Note:** For an update the `KAMP_Settings.cfg` is updated to enable LINE_PURGE and SMART_PARK.

These directories (and sub-directories) are entirely replaced:
- /usr/data/nginx/
- /usr/data/moonraker-env/

## Reinstall Mode

This mode deletes the `/usr/data/pellcorp.done` file and initiates a re-installation, and restarts of services that need it.

So you would trigger an reinstall like this:
```
/usr/data/pellcorp/k1/installer.sh --reinstall
```

**Note:** A reinstall will automatically determine what probe you currently have, by checking
for the presence of a `microprobe.cfg', `bltouch.cfg' or 'cartographer.cfg' in the `/usr/data/printer_data/config` directory, but
 you can override this to setup for a different probe by passing an argument on the command line like so:

```
/usr/data/pellcorp/k1/installer.sh --reinstall bltouch
```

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

# Post Installation

## Cartographer

### Serial Device configuration

**TODO:** This step may soon be automated, but for the moment it is still manual.

After installing you must update the cartographer.cfg with the correct cartographer serial device address.  Find the serial device for the cartographer, from the command line:

```
ls /dev/serial/by-id/usb-Cartographer*
```

Then replace the line from `cartographer.cfg`:

```
serial: /dev/serial/by-id/%REPLACE_ME%   # change this line to have your cartographer id.
```

with your serial device, and restart klipper.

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

# Errors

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
