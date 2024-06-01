**I WILL NOT BE HELD RESPONSIBLE IF YOU BRICK YOUR PRINTER - INSTALLING CUSTOM FIRMWARE IS A RISK**

# What is this?

Instructions on setting up your K1 with a Microprobe (Blouch or Crtouch can work too), Fluidd, Guppyscreen, latest klipper and no creality gcode!

This project is a work in project, I am still actively working on it, so keep that in mind, there are bound to be issues that might need fixing or assumptions I have made that do not suit your situation.   I made this project mostly for my needs, so its expected that you might have different needs and want to tweak things.   I will do my best to help you, but I am not an expert.

# Is this for me?

- This guide is for anyone who wants to use a Microprobe, Bltouch or Crtouch with their K1, and use latest klipper and no Creality Gcode.

- If you wish to keep using the nozzle for levelling and z-offset, this is not the guide you are looking for!

- If you wish to use a cartogropher probe, this is is not the guide you are looking for, check out this instead: https://discord.com/channels/1154500511777693819/1185022622933733477

- If you want to use your strain guages but not prtouch, then check this out instead:
https://github.com/cryoz/K1_tenso_manual/blob/main/README_ENG.md

- If you wish to use the Guilouz Helper script, this guide is not the guide you are looking for!   The Guilouz Helper and Creality scripts for Mainsail and Fluid are **not** compatible with this project.

# Assumptions

**This guide currently assumes a K1.   Soon K1C and K1 Max will be supported, but only for difference probe configuration, and initially
there will be some post installation fixes required for the K1 Max.

I have made the assumption that you have a physically mounted Microprobe, Bltouch or CrTouch and connected it to the toolhead board with the right cable.

If you need more help with that, you can take a look at one of these guides:

- https://github.com/pellcorp/creality/wiki/BIQU-MicroProbe-v2
- https://github.com/pellcorp/creality/wiki/K1-Bltouch

# Using my custom rooted firmware

You can use my custom prerooted firmware, I have done all of the testing for the installer against this firmware freshly factory reset.  You can download the image here: https://github.com/pellcorp/downloads/blob/main/creality/k1/firmware/CR4CU220812S11_ota_img_V6.1.3.3.8.img.  It is based on Creality firmware version 1.3.3.8, refer to https://github.com/pellcorp/creality/tree/main/firmware for more information.

## Important

The installer will update the firmware on your nozzle MCU, I am unsure how easy it is to return to stock after this, I assume it should work
as the mcu updater should force downgrade to a compatible firmware, but i have not tested that.

## Probes

This process assumes a Microprobe, Bltouch or CrTouch are used for levelling, and manual z-offset calibration, some assumptions have been
made in the default configuration, and I have listed the models I assumed you would use to mount the probe for the `microprobe.cfg` and `bltouch.cfg`.

### Microprobe

The configuration assumes you are using this mount: https://www.printables.com/model/867527-k1-biqu-microprobe-mount-remix

### Bltouch

The configuration assumes you are using this mount: https://www.printables.com/model/666186-creality-k1-bltouch-adapter

**Note:** The configuration file assumes a bltouch is mounted on the back of the tool head, you **will** have to tweak the `bltouch.cfg` `[bed_mesh], [screws_tilt_adjust], etc` for a different mount.

### CrTouch

I don't have a crtouch, thus I can't really provide any guidance or a sample config file at this time.

## Emergency Factory Reset

If the worst happens and you somehow get locked out (for instance for whatever reason the dropbear ssh session does not start or wifi config gets all screwy, it is possible to trigger a emergency factory reset.

It is very easy, you just need to create a empty file called `emergency_factory_reset` on a USB key and make sure the USB key is plugged in, then power cycle the printer, this will initiate a factory reset.

**IMPORTANT:** This factory reset method will rename the `emergency_factory_reset` to `emergency_factory_reset.old` to avoid a boot loop, so if you need to use this method again you will need to rename the file.

**IMPORTANT:** This factory reset method will remove the special service file `/etc/init.d/S58factoryreset` from the k1 (unless you are using my prerooted image), so you won't be able to use it to recover a k1 unless the installer is run again.

**Note:** This method does not reset wifi or root access

## USB key plugged in with debugmode_JumpSelftest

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

**NOTE:** Using this factory reset method may produce a 3002 error on the screen if you are using my firmware image, this can be safely ignored, its just we did not do a full factory reset, and we dont need the screen anyway as we are about to install guppy screen

![error3002.png](image/error3002.png)

# Installation

There is now an installation script to do all following steps:

- Disable creality services
- Install Emergency Factory Reset feature
- Install Entware and Enable SFTP / SCP
- Install Moonraker
- Install Nginx
- Install Fluidd and Fluidd Config
- Install Mainsail and Mainsail Config
- Install KAMP
- Install Vanilla Klipper
- Install Guppyscreen
- Setup Microprobe or Bltouch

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

By default with no arguments, the installer.sh will setup for a microprobe, if you have a bltouch pass an argument to the installer.sh script as `bltouch`, so you would run:

```
/usr/data/pellcorp/k1/installer.sh bltouch
```

Here is an example of a good run: [Installer Log](installer.log)

## Currently this script is only supported for the K1 and K1C and K1M (manual steps are required for K1M)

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
[2020-03-01 20:00:13] fw_update success
```

**Source:** https://github.com/K1-Klipper/installer_script_k1_and_max?tab=readme-ov-file

# KAMP Configuration

This is pure KAMP, this is not Guilouz KAMP, so its configured just like KAMP on any Klipper printer.

The `KAMP_Settings.cfg` is available from Fluidd or Mainsail file browser, and you can configure 
KAMP to enable the whole KAMP experience including Adaptive mesh, or just use the Line Purge and
Smart Park features.

You should only need to touch the first section which looks like this:

```
# Below you can include specific configuration files depending on what you want KAMP to do:

#[include ./KAMP/Adaptive_Meshing.cfg]       # Include to enable adaptive meshing configuration.
[include ./KAMP/Line_Purge.cfg]             # Include to enable adaptive line purging configuration.
#[include ./KAMP/Voron_Purge.cfg]            # Include to enable adaptive Voron logo purging configuration.
#[include ./KAMP/Smart_Park.cfg]             # Include to enable the Smart Park function, which parks the printhead near the print area for final heating.
```
By default when first installed the `./KAMP/Line_Purge.cfg` will be enabled by Adaptive Klipper meshes will be used instead of KAMP ones.

**Important:** Do not enable `./KAMP/Adaptive_Meshing.cfg` if you are using klipper built in `BED_MESH_CALIBRATE ADAPTIVE=1 ADAPTIVE_MARGIN=5` feature as they will conflict in unfortunate ways!!!!

**Source:** https://github.com/kyleisah/Klipper-Adaptive-Meshing-Purging

# Updating **COMING SOON**

I am introducing basic update support for an existing installation

## Updating my repo

First of all you need to upgrade the [pellcorp/creality](https://github.com/pellcorp/creality/) repo, you can do this like so:

```
/usr/data/pellcorp/k1/installer.sh --update-repo
```

## Install Mode

The default 'install' mode will run the install for each step that has not previously been successfully completed.  The installer keeps track of what steps have been completed by writing to the `/usr/data/pellcorp.done` file.

This mode is also handy if for some reason a section failed, say due to a git timeout, you can just rerun the installer and it will start from the step it failed.

## Update Mode

This mode should be the default for an existing installation, as it will install new features but also update existing features as required and restart services as required.

## Reinstall Mode

This mode deletes the `/usr/data/pellcorp.done` file and initiates a re-installation, and restarts of services that need it.


**Note:** A reinstall will automatically determine what probe you currently have, by checking
for the presence of a `microprobe.cfg' or `bltouch.cfg' in the `/usr/data/printer_data/config` directory, but
 you can override this to setup for a different probe by passing an argument on the command line like so:

```
/usr/data/pellcorp/k1/installer.sh --reinstall bltouch
```

## What config files overridden for an update?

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
- GuppyScreen/Scripts/*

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

## What additional config files overridden for a reinstall?

The following additional files are overridden for a reinstall:

For `/usr/data/printer_data/`:
- moonraker.secrets

For `/usr/data/printer_data/config/`:
- KAMP_Settings.cfg
- webcam.conf
- notifier.cfg
- bltouch.cfg
- bltouch-k1.cfg
- bltouch-k1m.cfg
- microprobe.cfg
- microprobe-k1.cfg
- microprobe-k1m.cfg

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

At least PID tuning (bed and extruder) and input shaping is required for acceptable printing.  If you try and print
after running the installer.sh and a power cycle but before any calibration you will most likely have horrendous
quality, the worst you have ever seen on the k1.   After PID tuning and input shaping you should see the same kind
of quality as you get with stock k1 + input shaper fix.

## Pid Tuning

https://www.klipper3d.org/Config_checks.html?h=pid#calibrate-pid-settings

For example you might run these:

```
PID_CALIBRATE HEATER=extruder TARGET=230
PID_CALIBRATE HEATER=heater_bed TARGET=60
```

## Input Shaping

There is no default configuration for input shaping so its basically disabled out of the box.

You can use the `SHAPER_CALIBRATE` macro to run input shaping, just be sure to `SAVE CONFIG` at the end, to choose the automatically selected shaper config, be aware though that the shaper chosen might be suboptimal due to a slight different in vibrations between two options, so you should probably review the output and potentially choose an alternative if it gives you higher recommended max acceleration for minimal increase in vibration

## Other Calibrations

https://github.com/SoftFever/OrcaSlicer/wiki/Calibration

Note the default value for pressure advance is set to: `0.04`

## Z Offset calibration

For the microprobe and bltouch a default z-offset is configured, but its a good idea to do a probe calibration, I suggest doing this calibration after heating the nozzle to your normal temp or you can just adjust your z-offset while printing a test print.

## Default Mesh Profile

By default the `custom_gcode.cfg` file does **not** use adaptive mesh, it assumes you have created a 'default' bed mesh and will use that for all prints.   You can change the `custom_gcode.cfg` to enable adaptive bed meshes as follows:

```
BED_MESH_CALIBRATE ADAPTIVE=1 ADAPTIVE_MARGIN=5
#BED_MESH_PROFILE LOAD=default
```

To create a default bed mesh for your printer, heat your bed to your desired temperature for at least 10 minutes and then generate the mesh and save it!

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

The fork of klipper I have is as close to upstream as possible, it has the absolute minimum of changes to support running on a K1, the changes required to build the MCU firmware are a bit more complicated the the version of klipper that runs klippy.

I have provided a guide for how I build my version fork of klipper:
https://github.com/pellcorp/klipper/wiki/Building-Klipper

There are actually 3 different branches of klipper in my klipper fork of interest: https://github.com/pellcorp/klipper/wiki/Klipper-Branches

TODO - I have build updated versions of the nozzle, bed, main board and host klipper, but I have not as yet tested them, hopefully soon, to date we continue to use the firmware provided from https://github.com/k1-klipper/klipper project.