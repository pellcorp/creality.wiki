**I AM NOT RESPONSIBLE FOR DAMAGE TO YOUR PRINTER - INSTALLING CUSTOM FIRMWARE IS A RISK**

# What is this?

Instructions on setting up your K1, K1c or K1 Max with a probe, Fluidd, Mainsail, KAMP, Guppyscreen and vanilla Klipper and no creality gcode!

This project is for anyone who wants to use a Microprobe, BLTouch, 3dtouch, Crtouch, Cartographer or BTT Eddy with their K1, K1C or K1 Max and use vanilla klipper and no Creality Gcode.

If you wish to keep using the nozzle for levelling and z-offset, this is not the guide you are looking for!

If you want to use your strain guages but not prtouch, then check this out instead:
https://github.com/cryoz/K1_tenso_manual/blob/main/README_ENG.md

If you wish to use the Guilouz Helper script, this guide is not the guide you are looking for!   The Guilouz Helper and Creality scripts for Mainsail and Fluid are **not** compatible with this project.

**Note:** Lidar is not supported by this project, it uses proprietary code from creality, in addition for microprobe and in future btt eddy users, the lidar mount is used for mounting the probe.

This project supports the following probes:

- Microprobe
- BLTouch, 3dTouch, CrTouch
- Cartographer - Carto Touch and Carto Scan (old style)
- BTT Eddy

The installation script will perform the following steps:

- Disable creality services
- Install Emergency Factory Reset feature
- Install Bash
- Replace Creality cam_app and old mjpg_streamer with entware mjpg_streamer
- Install Moonraker
- Install Moonraker Timelapse - no longer enabled by default
- Install Nginx
- Install Fluidd and Fluidd Config
- Install Mainsail
- Install KAMP
- Install Vanilla Klipper
- Install Guppyscreen
- Setup bltouch/crtouch/3dtouch, Microprobe, Cartographer/Cartotouch or Btt Eddy

**Note:** For cartographer and cartotouch, the installer will use the pellcorp/k1-carto-klipper klipper fork.  For all other probes the installer will use the pellcorp/klipper klipper fork.   The pellcorp/k1-carto-klipper fork is based on the k1-carto branch from https://github.com/K1-Klipper/klipper.

Support for the following additional software:
- OctoEverywhere
- OctoApp

Installing OctoEverywhere and OctoApp Companion App are not recommended, as they both use around 100MB of the 200MB total Ram on a K1, K1C or K1 Max.

# Where can I get help?

Come on over to pellcorp discord server, here is the invite https://discord.com/invite/2uGDzyJ3WX

The #simple-af-support has been setup for anyone wanting support

# Assumptions

This guide assumes you have a K1, K1C or K1 Max and you are running stock creality firmware 1.3.3.5 or higher, or alternately you are using  [my prerooted firmware](https://github.com/pellcorp/creality/wiki/Prerooted-K1-Firmware).   Any other pre-rooted firmware is explicitly not supported and the installer.sh will validate this and refuse to proceed if you try to use it on different firmware.

I have made the assumption that you have a physically mounted Microprobe, Bltouch, 3dtouch, CrTouch, Cartographer or BTT Eddy and connected to your K1 with the right cable.

If you need more help with physically mounting the probes, you can take a look at one of these guides:

- https://github.com/pellcorp/creality/wiki/BIQU-MicroProbe-v2#cable--connectors
- https://github.com/pellcorp/creality/wiki/K1-Bltouch#what-hardware-do-i-need

**IMPORTANT:** Any information other than physically mounting the probe in these guide should be ignored as its specific to helper script installations and is not compatible.

## Probes

This process assumes you are using one of the following probes for levelling:

- Microprobe
- BLTouch, Crtouch or 3dtouch
- Cartographer
- Carto Touch
- BTT Eddy

It is assumed that you will use the [Paper Test Method](https://www.klipper3d.org/Bed_Level.html#the-paper-test) for manual z-offset calibration.

Some assumptions have been made in the default configuration, and I have listed the models I assumed you would use to mount the probe.

### Microprobe

The configuration assumes you are using this mount: https://www.printables.com/model/867527-k1-biqu-microprobe-mount-remix

**IMPORTANT:** The default microprobe.cfg assumes a V2 microprobe so a post install change to `[probe]` section of `printer.cfg` will be required for a V1.

Have a look at the printer.cfg after the install has finished and have a look at the commented V1 pin config.

**Note:** The configuration file assumes a microprobe is mounted on the side of the tool head. You must make additional changes to the microprobe-k1.cfg or microprobe-k1m.cfg files before trying to home your printer.

### BLTouch, 3dtouch or Crtouch

The configuration assumes you are using this mount: https://www.printables.com/model/666186-creality-k1-bltouch-adapter

**Note:** The configuration file assumes a bltouch is mounted on the back of the tool head.   If you have a Crtouch or are mounting your bltouch or 3dtouch using a different model, you must make additional changes to the bltouch-k1.cfg or bltouch-k1m.cfg files before trying to home your printer.

### Cartographer

The configuration assumes you are using the D3vil Design mount, models for which can be found here:
https://www.printables.com/model/684338-k1-k1max-eddy-current-mount-cartographer

Follow the [Assembly Manual](https://docs.google.com/document/d/1iOOGeqHqNmlJenYUOr2cGRdccpGq-NLx-ezH2wCMzag/edit?usp=sharing)

If you want a cable bracket for stock then grab it from here https://makerworld.com/en/models/248418

### Carto Touch

The configuration assumes you are using the D3vil Design mount, models for which can be found here:
https://www.printables.com/model/684338-k1-k1max-eddy-current-mount-cartographer

Follow the [Assembly Manual](https://docs.google.com/document/d/1iOOGeqHqNmlJenYUOr2cGRdccpGq-NLx-ezH2wCMzag/edit?usp=sharing)

If you want a cable bracket for stock then grab it from here https://makerworld.com/en/models/248418

It is assumed that you have flashed your carto with the survey firmware **before** starting the installation!!!

I have put together a basic guide for this [here](https://github.com/pellcorp/creality/wiki/Flashing-Carto-Firmware-on-Ubuntu)

### BTT Eddy

The configuration assumes you are using this mount: https://www.printables.com/model/965667-wip-k1-btt-eddy-rear-mount-v4

If you want a cable bracket for stock then grab ZIMZ excellent cable bracket from here https://www.printables.com/model/783379-zimz-clippy-cartographer-cable-holder

It is assumed that you have flashed your eddy with the firmware from https://github.com/pellcorp/klipper/blob/master/fw/K1/btteddy.uf2
**before** starting the installation!!!

I have put together a guide for flashing the btt eddy [here](https://github.com/pellcorp/creality/wiki/Flashing-BTT-Eddy-on-Ubuntu)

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

**IMPORTANT:** Do not `CTRL-C` or close the terminal running this command until your printer disconnects the session itself, doing so will interrupt the factory reset and leave things in a weird state.

**Note:** If you factory reset your printer after using this project, the creality stock screen will most likely show a 3002 error.  This is perfectly normal, it just means that the firmware flashed to the Nozzle, Bed and MCU is too new.  If you wish to return to stock and/or Guilouz helper, just physically restart the printer a second time and the error will go away.  If you are going to reinstall this project, you do not need to do anything, we will be replacing the stock screen with guppyscreen soon enough.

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
wget --no-check-certificate "https://raw.githubusercontent.com/pellcorp/creality/main/k1/ssh/git-ssh.sh" -O /root/git-ssh.sh
chmod 777 /root/git-ssh.sh
wget --no-check-certificate "https://raw.githubusercontent.com/pellcorp/creality/main/k1/ssh/pellcorp-identity" -O /root/.ssh/pellcorp-identity
export GIT_SSH_IDENTITY=pellcorp
export GIT_SSH=/root/git-ssh.sh
git clone git@github.com:pellcorp/creality.git /usr/data/pellcorp
cd /usr/data/pellcorp && git remote set-url origin https://github.com/pellcorp/creality.git && cd
</pre>
</details>

<details>
<summary>Config Overrides</summary>
If you have pellcorp-overrides in github but not stored locally, [you need to recreate the /usr/data/pellcorp-overrides directory](#create-local-repo)

To run the script, you must specify the probe you want to use.
</details>

### Microprobe

```
/usr/data/pellcorp/k1/installer.sh --install microprobe
```

### BLTouch, 3dTouch or CrTouch

```
/usr/data/pellcorp/k1/installer.sh --install bltouch
```

**Note:** For a Crtouch and 3dtouch you use the bltouch argument, you may need to adjust configuration after installation depending on what model you are using to mount the probe.

### Cartographer

```
/usr/data/pellcorp/k1/installer.sh --install cartographer
```

### Carto Touch

```
/usr/data/pellcorp/k1/installer.sh --install cartotouch
```

### BTT Eddy

```
/usr/data/pellcorp/k1/installer.sh --install btteddy
```

<details>
<summary>RPC failed; curl 18 transfer closed</summary>
You might get this error:

```
error: RPC failed; curl 18 transfer closed with outstanding read data remaining
fatal: the remote end hung up unexpectedly
fatal: early EOF
fatal: index-pack failed
```

Just rerun the installer.sh script (with the same probe argument), it will start from the stage that failed (most of the time this
will be the Installing Klipper stage!)

You can also prefix the installer command with `AF_GIT_CLONE=ssh` to force git to clone via ssh, this will take a **lot** longer, but it will never time out, so its good in a pinch if you are getting repeated klipper repo clone failures.
</details>

## MCU Firmware updates are pending

At the end of the installer process if you get a message like this:

```
MCU Firmware updates are pending you need to power cycle your printer!
```

It means that new MCU firmware updates need to be applied and this can only be done by power cycling the printer.  After your printer is power cycled you can verify firmware was updated with the `CHECK_FIRMWARE` macro from Fluidd or Mainsail or you can run the `/usr/data/pellcorp/k1/check-firmware.sh`, in either case if you see this message:

```
Your MCU Firmware is up to date!
```

Your printer MCU firmware was updated successfully.   If you still see the `MCU Firmware updates are pending you need to power cycle your printer!` message after a power cycle, check the `/tmp/mcu_update.log`, you may be asked to provide this file on Discord if you need additional assistance, sometimes an additional power cycle can solve the problem, there is a very short window of time (15 seconds) in which the MCU firmware can be updated, so  there is a chance it will work after an additional power cycle.

# Post Installation

**Note:** After you have restarted your printer, fluidd will be available so you can do most of the remaining configuration from your browser.

## Microprobe and BLTouch, 3dTouch and CrTouch Z offset

This project does not support auto z-offset.

For the microprobe and bltouch/3dtouch/crtouch it is **extremely** important to do the PROBE_CALIBRATE step to configure your z-offset, regardless of what model you have used to mount the probe!

![image](https://github.com/user-attachments/assets/47415841-f915-4767-a971-01811164ee79)

You should use something like the [Paper Test Method](https://www.klipper3d.org/Bed_Level.html#the-paper-test) for this z-offset calibration.

The default z-offset for Microprobe and BLTouch, 3dTouch and CrTouch is 0, so your prints won't stick without doing this step.

## Carto Touch

**Source:** https://docs.cartographer3d.com/cartographer-probe/survey-touch

**IMPORTANT:** Please make sure that the stepper_z section has the `endstop_pin` value set to `probe:z_virtual_endstop`!  If you have inadvertently made a change to the `printer.cfg` after running the installer and somehow changed this value to something else, your probe will not trigger and your bed will experience the nozzle up close and personal, as in it will try to dig a hole into the bed.

<details>
<summary>Manual Cartographer Serial Device configuration</summary>
You may have to update the [scanner] section in the cartotouch.cfg with the correct cartographer serial device address.   If the installer was not able to determine the correct serial device, you will see a warning in the installer in that case: `WARNING: There does not seem to be a cartographer attached - skipping auto configuration`

Open the `cartotouch.cfg` in fluidd or mainsail and edit it there if needed.

Find the serial device for the cartographer, from the command line:
```
ls /dev/serial/by-id/usb-Cartographer*
```

Then replace the `[scanner]` line from `cartotouch.cfg`:

```
serial:/dev/serial/by-id/XXX   # change this line to have your cartographer id.
```

So it should then look something like:

```
serial: /dev/serial/by-id/usb-Cartographer_614e_160020001343303856303820-if00
```

Restart klipper if you had to change the `serial` entry.
</details>

### Troubleshooting

https://docs.cartographer3d.com/cartographer-probe/survey-touch/survey-troubleshooting

### Booty Gantry Bed Mesh changes

If you are using the booty gantry and gantry mount, you will need to adjust the bed mesh configuration in the `cartographer-k1.cfg` or `cartographer-k1m.cfg`, which you can find in the files section of Fluidd.

### Calibration

It is a good idea to heat the nozzle to 150c for this step first!

1. Home X Y (G28 X Y)
2. Heat Nozzle to 150c (so that any filament can be removed from nozzle)
3. Centre nozzle over bed
4. Using Force Move, move your bed plate 2-3 mm away from the nozzle 
5. Run `CARTOGRAPHER_TOUCH METHOD=manual`
Follow the [Paper Test Method](https://www.klipper3d.org/Bed_Level.html#the-paper-test)
Upon completion *`SAVE_CONFIG`*

After the save config you have todo the CARTOGRAPHER_THRESHOLD_SCAN

**WARNING:** For this next step, it is really important to be near your printer for this step, because if there
is any issue with the printer configuration or your carto probe, its possible the nozzle will dig itself into the bed, so be hovering over that e-stop button!

1. Home All (`G28`)
2. Centre nozzle over bed
3. Heat Nozzle to 150c (`M109 S150`) so that any filament can be removed from nozzle
4. Execute `CARTOGRAPHER_THRESHOLD_SCAN MIN=400 MAX=3500 STEP=100 VERIFY_SAMPLES=50 TARGET=0.08`
Upon completion *`SAVE_CONFIG`*

After the save config you have to do the touch calibration.   

**WARNING:** For this next step, it is really important to be near your printer for this step, because if there
is any issue with the printer configuration or your carto probe, its possible the nozzle will dig itself into the bed, so be hovering over that e-stop button!

1. Home All (`G28`)
2. Heat Nozzle to 150c (`M109 S150`) so that any filament can be removed from nozzle
3. Execute `CARTOGRAPHER_TOUCH CALIBRATE=1`
Upon completion *`SAVE_CONFIG`*

**Note:** For the other calibrations, you were prompted to SAVE_CONFIG, for this particular calibration for whatever reason (maybe an oversight), the SAVE_CONFIG text is not output in the console after running the step, however the Save Config and Restart button at the top of Fluidd or the equivalent in Mainsail should have become active even so.

**Source:** https://docs.cartographer3d.com/cartographer-probe/survey-touch

### First Print

For this first print you can go and do the tuning first (PID Tuning, etc) or you can go ahead and optimise your scanner_touch_z_offset using baby stepping, as documented here: https://docs.cartographer3d.com/cartographer-probe/survey-touch#first-print

## Cartographer

**IMPORTANT:** Please make sure that the stepper_z section has the `endstop_pin` value set to `probe:z_virtual_endstop`!  If you have inadvertently made a change to the `printer.cfg` after running the installer and somehow changed this value to something else, your probe will not trigger and your bed will experience the nozzle up close and personal, as in it will try to dig a hole into the bed.

<details>
<summary>Manual Cartographer Serial Device configuration</summary>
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
</details>

### Troubleshooting

https://docs.cartographer3d.com/cartographer-probe/troubleshooting

### Booty Gantry Bed Mesh changes

If you are using the booty gantry and gantry mount, you will need to adjust the bed mesh configuration in the `cartographer-k1.cfg` or `cartographer-k1m.cfg`, which you can find in the files section of Fluidd.

### Calibration

1. Move your bed plate 2-3 mm away from the nozzle 
2. On the homescreen of your web UIX, press the **`CARTO_CALIBRATE`** macro and wait for the Z offset wizard to pop up.
Follow the [Paper Test Method](https://www.klipper3d.org/Bed_Level.html#the-paper-test)
Upon completion *`SAVE_CONFIG`*

### Important Safety Check

While your motors are disabled, manually move the bed away from the nozzle (at least a fist away) and type into klipper’s console: **`M119`**.

If your Z endstop is `OPEN` you are safe to continue however if it is `TRIGGERED` re-do step 2 or begin troubleshooting.

3. If you have verified that your Z endstop is functioning correctly, please home all. If the nozzle crashes please e-stop the printer and re-try from step 1.

4. You may now run **`BED_MESH_CALIBRATE`** to produce your first mesh! Save this one complete, make any tramming adjustments you require to make the bed flat. 

**Source:** https://github.com/K1-Klipper/cartographer-klipper/blob/master/README.md

## BTT Eddy

**Source:** https://ballaswag.github.io/blog/creality-k1-btt-eddy-guide/

### Calibration

1. Position the nozzle to the middle of the bed
2. Force move your printer so that that eddy is about 20mm above the bed
3. Centre nozzle over bed again
4. With Eddy ~20mm above bed, run `LDC_CALIBRATE_DRIVE_CURRENT CHIP=btt_eddy`
5. Move bed closer to nozzle (this makes life easier when calibrating z offset)
6. Run SAVE_CONFIG

7. Home X and Y (`G28 X Y`)
8. Centre nozzle over bed again
9. Run `PROBE_EDDY_CURRENT_CALIBRATE CHIP=btt_eddy` (Triggers manual z offset calibration - paper test)
10. Use the z-offset prompt from fluidd/mainsail to do paper test calibration.
11. Run SAVE_CONFIG

You can now run your first bed mesh:
`BED_MESH_CALIBRATE`

TODO - additional details about z-offset etc

**Source:** https://ballaswag.github.io/blog/creality-k1-btt-eddy-guide/

**Source:** https://github.com/bigtreetech/Eddy

## Tuning

At least PID tuning (bed and extruder) and input shaping is required for acceptable printing.  If you try and print after running the installer.sh and a power cycle but before any calibration you will most likely have horrendous quality, the worst you have ever seen on the k1.   After PID tuning and input shaping you should see the same kind of quality as you get with stock k1 + input shaper fix.

### Pid Tuning

https://www.klipper3d.org/Config_checks.html?h=pid#calibrate-pid-settings

For example you might run these:

```
PID_CALIBRATE_BED BED_TEMP=65
PID_CALIBRATE_HOTEND HOTEND_TEMP=230
```

**Note:** The `PID_CALIBRATE_BED` and `PID_CALIBRATE_HOTEND` macros are located in the `useful_macros.cfg` file and they have defaults
values for BED_TEMP and HOTEND_TEMP so you can just run them by clicking on them if you want that same temperature.

### Input Shaping

There is no default configuration for input shaping so it is essentially disabled out of the box.

You can use the `SHAPER_CALIBRATE` macro to run input shaping, just be sure to `SAVE CONFIG` at the end, to choose the automatically selected shaper config, be aware though that the shaper chosen might be suboptimal due to a slight different in vibrations between two options, so you should probably review the output and potentially choose an alternative if it gives you higher recommended max acceleration for minimal increase in vibration

### Other Calibrations

Refer to https://github.com/SoftFever/OrcaSlicer/wiki/Calibration for more calibrations

Note the default value for pressure advance is set to: `0.04`

## Moonraker Timelapse

Moonraker timelapse is installed but not enabled by default.  To enable it there are a few steps, you need to add the following include to printer.cfg:

```
[include timelapse.cfg]
```

And uncomment the `[include timelapse.conf]` in moonraker.conf, you will need to restart moonraker **and** klipper after this, you can that via the fluidd or mainsail services section.

If you see these messages:

```
 15:14:24  // Unknown command:"_SET_TIMELAPSE_SETUP"
15:14:24  // Unknown command:"HYPERLAPSE"
```
It means you have not as yet properly restarted moonraker and/or klipper.    If in doubt just power cycle your machine.

## KAMP Configuration

The installer enables the KAMP LINE_PURGE and SMART_PARK macros in START_PRINT, but we use Klipper adaptive mesh, since the KAMP adaptive mesh and the klipper adaptive mesh are exactly the same feature wise, and even by the same author, this project won't offer KAMP adaptive mesh as a configuration option.

**Source:** https://github.com/kyleisah/Klipper-Adaptive-Meshing-Purging

## Octoeverywhere

**WARNING:** **This app starts a service on the K1 which uses almost 100MB of ram out of a total of 200MB on the whole system, this will cause swap thrashing and performance issues elsewhere on the system.**

You can install octoeverywhere using their installer, the basic instructions are:

```
git clone https://github.com/QuinnDamerell/OctoPrint-OctoEverywhere.git /usr/data/octoeverywhere
export PATH=/opt/bin:/opt/sbin:$PATH
cd /usr/data/octoeverywhere/
./install.sh
```

**Note:** It is important you include the PATH command before running the octoeverwhere installer, this is because the installer
is relying on entware version of python being first in the PATH to succeed!

**Source:** https://blog.octoeverywhere.com/remote-access-for-the-creality-k1-and-k1-max/ (But only step 5)

Note when using the camera the CPU usage is still pretty high and you could run into Timer too close issues on the K1.

## OctoApp

**WARNING:** **This app starts a service on the K1 which uses almost 100MB of ram out of a total of 200MB on the whole system, this will cause swap thrashing and performance issues elsewhere on the system.**

You can install OctoApp Companion Plugin using their installer, the basic instructions are:

```
git clone https://github.com/crysxd/OctoApp-Plugin /usr/data/octoapp
export PATH=/opt/bin:/opt/sbin:$PATH
cd /usr/data/octoapp/
./install.sh
```

**Note:** It is important you include the PATH command before running the OctoApp installer, this is because the installer
is relying on entware version of python being first in the PATH to succeed!

Select option 3 for the default web interface

![image](https://github.com/user-attachments/assets/ad5cd10b-029a-4f6d-8af0-d35582a4b352)
**Source:** https://github.com/crysxd/OctoApp-Plugin/wiki/Installation-on-Creality#appendix-manual-installation

Note when using the camera the CPU usage is still pretty high and you could run into Timer too close issues on the K1.

# Configuring Timezone

The /etc/init.d/S58factoryreset has recently been updated not to delete the /etc/localtime, so you can configure it once and it should survive any number of factory resets, following the excellent guide here:
https://guilouz.github.io/Creality-Helper-Script-Wiki/firmwares/change-date-and-time/

# Updating and Reinstalling

There is support for updating an existing installation without needing a factory reset.   This cannot be used
to update a printer which runs the helper-script or creality fluidd/mainsail scripts!!!

## Updating my repo

First of all you need to upgrade the [pellcorp/creality](https://github.com/pellcorp/creality/) repo, you can do this like so:

```
/usr/data/pellcorp/k1/installer.sh --update-repo
```

**Note:** You can do this step from moonraker now as well in the Update Software section of Fluidd or Mainsail.

<details>
<summary>Old Repo Update</summary>
If instead of new changes from git you get a message which looks like this:

```
/usr/data/nginx/sbin/nginx is already running

Please power cycle your printer to activate updated klipper and perform any nozzle firmware update!
```
You have a very old version of the pellcorp/creality repo and need to update it manually first, like so:

```
cd /usr/data/pellcorp && git pull && cd
```
</details>

## Install Mode

The default 'install' mode will run the install for each step that has not previously been successfully completed.  The installer keeps track of what steps have been completed by writing to the `/usr/data/pellcorp.done` file.

This mode is also handy if for some reason a section failed, say due to a git timeout, you can just rerun the installer and it will start from the step it failed.

## Reinstall or Update Mode

These mode deletes the `/usr/data/pellcorp.done` file and initiates a re-installation, and restarts of services that need it.  The only difference between a `--reinstall` and a `--update` is the klipper and moonraker repositories are not deleted and recloned for an update, otherwise the process is exactly the same.

A reinstall essentially is almost 100% the same as a factory reset, except you do not need to git clone the pellcorp repo.  An update is almost the same as a reinstall, except it will not reclone klipper or moonraker and it will not reinstall entware.   So if you have installed something like octoeverywhere, a reinstall will require a reinstall of octoeverywhere, whereas an update should not.

**Note:** A update or reinstall will automatically determine what probe you are using and perform the update or reinstall as though you had specified a probe argument.   You can force a update or reinstall with a different probe (for instance from a microprobe to a cartographer), by passing the probe as an argument.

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
- guppyscreen.cfg
- sensorless.cfg
- KAMP_Settings.cfg
- webcam.conf
- bltouch-k1.cfg
- bltouch-k1m.cfg
- microprobe-k1.cfg
- microprobe-k1m.cfg
- cartographer.cfg
- cartographer-k1.cfg
- cartographer-k1m.cfg
- btteddy.cfg
- btteddy-k1.cfg
- btteddy-k1m.cfg

**Note:** Configuration overrides will automatically restore any customisations to **some** of these files, so generally you don't have to worry about manually reapplying customisations after running update or a reinstall.

For `/etc/init.d`:
- S13mcu_update
- S50dropbear
- S50nginx_service
- S55klipper_service
- S56moonraker_service
- S58factoryreset

These directories (and sub-directories) are entirely replaced:
- /usr/data/nginx/
- /usr/data/klipper/
- /usr/data/fluidd/
- /usr/data/mainsail/
- /usr/data/moonraker/
- /usr/data/moonraker-env/
- /usr/data/guppyscreen/
- /usr/data/cartographer-klipper/
- /usr/data/moonraker-timelapse/
- /usr/data/KAMP/

### Moonraker Database

For a reinstall the moonraker database is automatically backed up and restored.  There is currently no way to avoid this, so if you want to have a new moonraker database, just delete it before you run the reinstall.   A update will not touch the moonraker database.

For example:
```
rm -rf /usr/data/printer_data/database/
/usr/data/pellcorp/k1/installer.sh --reinstall
```

# References

# Pellcorp Klipper

The fork of klipper I have is as close to upstream as possible, it has the absolute minimum of changes to support running on a K1.

I have provided a guide for how I build my version fork of klipper:
https://github.com/pellcorp/klipper/wiki/Building-Klipper

# Emergency Factory Reset

If the worst happens and you somehow get locked out (for instance for whatever reason the dropbear ssh session does not start or wifi config gets all screwy, it is possible to trigger a emergency factory reset.

It is very easy, you just need to create a empty file called `emergency_factory_reset` on a USB key and make sure the USB key is plugged in, then power cycle the printer, this will initiate a factory reset.

**IMPORTANT:** This factory reset method will rename the `emergency_factory_reset` to `emergency_factory_reset.old` to avoid a boot loop, so if you need to use this method again you will need to rename the file.

**IMPORTANT:** This factory reset method will **not** remove the special service file `/etc/init.d/S58factoryreset` from the k1, so if you need it you can redo a factory reset even before reinstalling.

**Note:** This method does not reset wifi or root access

# Configuration Overrides

The `/usr/data/pellcorp-overrides` stores custom cfg and conf files as well as customisations you have made to some of the core config files such as printer.cfg.  The following core config files can have overrides saved for them:

- printer.cfg
- SENSORLESS_PARAMS variables in sensorless.cfg
- bltouch-k1.cfg
- bltouch-k1m.cfg
- microprobe-k1.cfg
- microprobe-k1m.cfg
- cartographer.cfg
- cartographer-k1.cfg
- cartographer-k1m.cfg
- btteddy.cfg
- btteddy-k1.cfg
- btteddy-k1m.cfg
- KAMP_Settings.cfg
- moonraker.conf

Please note the following files can not have customisations saved:

- start_end.cfg
- guppyscreen.cfg
- useful_macros.cfg
- fan_control.cfg
- Any config other than SENSORLESS_PARAMS variables in sensorless.cfg

You cannot override any core gcode macros or the macros in sensorless.cfg.   In addition Config Overrides will ignore the deletion of any section that is not an include.

When you factory reset your printer or use the `--update` or `--reinstall` options to the installer.sh, your customisations are overriden, to avoid this being a problem there is a CONFIG_OVERRIDES macro which can be used to save these customisations so that they can be automatically reapplied the next time you have to factory reset or run an `--update` or `--reinstall`.   You can also save this stuff to a pellcorp-overrides repository on github.

This is a recently added feature and it requires you to have factory reset against a recent release (27th June 2024 onwards).

**IMPORTANT:** You should run the CONFIG_OVERRIDES macro every time you make any chanages to either your own custom cfg or conf files, or make changes to any core config files.  There is no process monitoring your config directory for changes, this is Simple AF after all, and automatically doing stuff is not simple af!

**Note:** The first step in both a `/usr/data/pellcorp/k1/installer.sh --update` or `/usr/data/pellcorp/k1/installer.sh  --reinstall` is to backup your config-overrides, so that they can be reapplied, but they will be lost if you do a factory reset.

## Git Backups for Configuration Overrides

If the /usr/data/pellcorp-overrides is a git repo, calling the CONFIG_OVERRIDES or `/usr/data/pellcorp/k1/config-overrides.sh` will generate a new git commit and push it to origin if any files are changed.

### Create repository

Create a new `pellcorp-overrides` repository on your github account:

![image](https://github.com/pellcorp/creality/assets/274990/c3ee311f-df19-4173-89d1-efe26eae8a87)

**Note:** You don't actually have to call it pellcorp-overrides, you can call it whatever you want, but it should be a 
repository dedicated to just doing backups for this project.   Currently config-overrides.sh --repo only supports a single
configuration, hopefully soon I will add the ability to specify a branch so you can store multiple configurations in the same repository.

### Create a personal access token

Click [here](https://github.com/settings/tokens?type=beta) to create a fine grained personal access token.  Create a fine grained token and limit its access to just your pellcorp-overrides repository.   Make sure that Contents read and write access.

![image](https://github.com/pellcorp/creality/assets/274990/8c65ba4d-ec62-4fc2-a7a0-86b262d24010)

Make sure you limit it to just the new repository you created:

![image](https://github.com/pellcorp/creality/assets/274990/4cd9d4b8-ea7c-4c8b-8759-e03a9eb865e4)

**Source:** https://guilouz.github.io/Creality-Helper-Script-Wiki/helper-script/git-backup/

### Create Local Repo

You will need 3 pieces of information for this process to succeed:

1) Your github username
2) Your email address
3) The github token you just created

Ssh into your k1 and run the following:

```
export GITHUB_USERNAME=myusername
export EMAIL_ADDRESS=me@somewhere.com
export GITHUB_TOKEN="The token I just created"
export GITHUB_REPO=pellcorp-overrides
/usr/data/pellcorp/k1/config-overrides.sh --repo
```

If you want to setup the repository locally ignoring any local files in /usr/data/pellcorp-overrides, you can use the `--clean-repo` argument, instead of the `--repo` argument, which will rebase the local changes on top of the repo.

## Examples

An example of what the config overrides might look like:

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
