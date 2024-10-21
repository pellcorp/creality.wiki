**I AM NOT RESPONSIBLE FOR DAMAGE TO YOUR PRINTER - INSTALLING CUSTOM FIRMWARE IS A RISK**

This project (aka **Simple AF**) is for anyone who wants to use a Microprobe, BLTouch, 3dtouch, Crtouch, Cartographer or BTT Eddy with their K1, K1C or K1 Max and use vanilla klipper and no Creality Gcode.

If you wish to keep using the nozzle for levelling and z-offset, this is not the guide you are looking for!

If you want to use your strain guages but not prtouch, then check this out instead:
https://github.com/cryoz/K1_tenso_manual/blob/main/README_ENG.md

If you wish to use the Guilouz Helper script, this guide is not the guide you are looking for!   The Guilouz Helper and Creality scripts for Mainsail and Fluid are **not** compatible with this project.

**Note:** Lidar is not supported by this project, it uses proprietary code from creality.

This project supports the following probes:

- Microprobe
- BLTouch, 3dTouch, CrTouch
- Cartographer - Carto Touch (aka Survey Touch) and Carto Scan (old style)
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

Support for the following additional software:
- OctoEverywhere
- OctoApp

Installing OctoEverywhere and OctoApp Companion App are not recommended, as they both use around 100MB of the 200MB total Ram on a K1, K1C or K1 Max.

# Where can I get help?

Come on over to the pellcorp discord server, here is the invite https://discord.com/invite/2uGDzyJ3WX

The `#simple-af-support` channel has been setup for anyone wanting support.

# Firmware requirements

This guide assumes you have a K1, K1C or K1 Max and you are running stock creality firmware 1.3.3.5 or higher, or alternately you are using  [my prerooted firmware](https://github.com/pellcorp/creality/wiki/Prerooted-K1-Firmware).   Any other pre-rooted firmware is explicitly not supported and the installer.sh will validate this and refuse to proceed if you try to use it on different firmware.

# Slicer Settings

**WARNING:** If you have used a cartographer with k1-klipper, please note that the `PRINT_START` macro specified in their docs **is not supported** by this project.   You **must** change your Slicer Start Print Machine G-Code (see next)

There is an assumption that you are using a slicer like OrcaSlicer and Machine G-code like:

![image](https://github.com/user-attachments/assets/94a54935-6a30-411c-8b8c-3b54b4e9d3bc)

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

## Cartographer Model

If you want to select a particular [cartographer model](https://docs.cartographer3d.com/cartographer-probe/fine-tuning/cartographer-models) other than the default you can pass in an additional `START_PRINT` parameter:

![image](https://github.com/user-attachments/assets/7bb0072f-17ef-4ef3-8463-238e7fbdf7d9)

You can either hard code it to a particular model, like `CARTOGRAPHER_MODEL=mymodel` or you can specify a model based on orca slicer variables, such as `CARTOGRAPHER_MODEL="[curr_bed_type] - [filament_type]"`, but you have to make sure you have all the possible models
defined for each of the bed type and filament type combinations.

# Supported Probes

## Microprobe

The configuration assumes you are using a V2 probe with this mount https://www.printables.com/model/867527-k1-biqu-microprobe-mount-remix

If you need more help with physically mounting microprobe, you can take a look at: https://github.com/pellcorp/creality/wiki/BIQU-MicroProbe-v2#cable--connectors

**IMPORTANT:** Any information other than physically mounting the probe in the BIQU-MicroProbe-V2 guide should be ignored as its specific to helper script installations and is not compatible with this guide.

## BLTouch, 3dtouch or Crtouch

The configuration assumes you are using this mount: https://www.printables.com/model/666186-creality-k1-bltouch-adapter

If you need more help with physically mounting microprobe, you can take a look at: https://github.com/pellcorp/creality/wiki/K1-Bltouch#what-hardware-do-i-need

**IMPORTANT:** Any information other than physically mounting the probe in the K1-bltouch guide should be ignored as its specific to helper script installations and is not compatible with this guide! 

**IMPORTANT:** The configuration file assumes a bltouch is mounted on the back of the tool head.   If you have a Crtouch or are mounting your bltouch or 3dtouch using a different model, you must make additional changes to the bltouch-k1.cfg or bltouch-k1m.cfg files before trying to home your printer.

## Cartographer and Carto Touch (aka Survey Touch)

The configuration assumes you are using the D3vil Design mount, models for which can be found here:
https://www.printables.com/model/684338-k1-k1max-eddy-current-mount-cartographer

Follow the [Assembly Manual](https://docs.google.com/document/d/1iOOGeqHqNmlJenYUOr2cGRdccpGq-NLx-ezH2wCMzag/edit?usp=sharing)

If you want a cable bracket for stock then grab it from here https://www.printables.com/model/783379-zimz-clippy-cartographer-cable-holder

Alternatively you could try this: https://www.printables.com/model/893452-cartographer-cable-guide-for-k1k1-max

### Cartotouch Firmware

If you want to use cartotouch, you must have flashed your carto with the survey firmware **before** starting the installation!!!

You must have the `5.0.0 K1` scanner firmware:
![image](https://github.com/user-attachments/assets/0967087c-c874-4e74-94b6-8b8b77dc622c)

I have put together a basic guide for this [here](https://github.com/pellcorp/creality/wiki/Flashing-Carto-Firmware-on-Ubuntu)

It is really important you flash the K1 Specific Carto Touch firmware for best experience:
https://github.com/pellcorp/creality/wiki/Flashing-Carto-Firmware-on-Ubuntu#flashing-k1-carto-touch-v500-firmware

## BTT Eddy

The configuration assumes you are using this mount: https://www.printables.com/model/965667-wip-k1-btt-eddy-rear-mount-v4

If you want a cable bracket for stock then grab ZIMZ excellent cable bracket from here https://www.printables.com/model/783379-zimz-clippy-cartographer-cable-holder

Alternatively you could try this: https://www.printables.com/model/893452-cartographer-cable-guide-for-k1k1-max

Zero has provided an alternative mount which mounts where the lidar normally goes: https://www.printables.com/model/1012524-btteddy-creality-k1-k1c-k1-max-mount you can skip axis twist compensation if you use his mount, you will need to enable the alternative config in `btteddy.cfg` and btteddy-k1.cfg or btteddy-k1m.cfg after installation.

It is assumed that you have flashed your eddy with the firmware from https://github.com/pellcorp/klipper/blob/master/fw/K1/btteddy.uf2
**before** starting the installation!!!

I have put together a guide for flashing the btt eddy [here](https://github.com/pellcorp/creality/wiki/Flashing-BTT-Eddy-on-Ubuntu)

# Installation

The installation can only be performed on a printer which has been rooted and ssh granted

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

## Clone the Repo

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

## Config Overrides

If you have pellcorp-overrides in github but not stored locally, [you need to recreate the /usr/data/pellcorp-overrides directory](Configuration-Overrides#create-local-repo) before running the installer.sh!

## Run the installer

To run the script, you must specify the probe you want to use.

| Probe    | Installation Command |
| -------- | ------- |
| Microprobe  | `/usr/data/pellcorp/k1/installer.sh --install microprobe` |
| Bltouch, Crtouch, 3dtouch | `/usr/data/pellcorp/k1/installer.sh --install bltouch` |
| Cartographer | `/usr/data/pellcorp/k1/installer.sh --install cartographer` |
| Carto Touch | `/usr/data/pellcorp/k1/installer.sh --install cartotouch` |
| BTT Eddy | `/usr/data/pellcorp/k1/installer.sh --install btteddy` |


**WARNING:** If you wish to upgrade from cartographer to cartotouch, you must perform a `--clean-reinstall cartotouch` and redo all of your customisations, trying to perform a `--install cartotouch` will do nothing good!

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

# Post Installation

## MCU Firmware updates are pending

At the end of the installer process if you get this message:

```
MCU Firmware updates are pending you need to power cycle your printer!
```

It means that new MCU firmware updates need to be applied and this can only be done by power cycling the printer.  After your printer is power cycled you can verify firmware was updated with the `CHECK_FIRMWARE` macro from Fluidd or Mainsail, if you see this message:

```
Your MCU Firmware is up to date!
```

Your printer MCU firmware was updated successfully.   If you still see the `MCU Firmware updates are pending you need to power cycle your printer!` message after a power cycle, check the `/tmp/mcu_update.log`, you may be asked to provide this file on Discord if you need additional assistance, sometimes an additional power cycle can solve the problem, there is a very short window of time (15 seconds) in which the MCU firmware can be updated, so  there is a chance it will work after an additional power cycle.

## Booty Gantry Bed Mesh changes

If you are using the booty gantry and gantry mount, you will need to adjust the printer.cfg stepper configuration, and the bed mesh configuration in the `cartographer-k1.cfg` or `cartographer-k1m.cfg`.

## Microprobe

The default microprobe.cfg assumes a V2 microprobe a post install change to `[probe]` section of `printer.cfg` will be required for a V1.  Have a look at the printer.cfg after the install has finished and have a look at the commented V1 pin config.

The configuration file assumes a microprobe is mounted on the side of the tool head. You must make additional changes to the microprobe-k1.cfg or microprobe-k1m.cfg files before trying to home your printer.

For the microprobe it is **extremely** important to do the PROBE_CALIBRATE step to configure your z-offset, regardless of what model you have used to mount the probe!

![image](https://github.com/user-attachments/assets/47415841-f915-4767-a971-01811164ee79)

You should use the [Paper Test Method](https://www.klipper3d.org/Bed_Level.html#the-paper-test) for this z-offset calibration.

**Note:** The default z-offset for Microprobe is 0, so your prints won't stick without doing this step.

## BLTouch, 3dTouch and CrTouch

### Z-Offset

Follow the [Paper Test Method](https://www.klipper3d.org/Bed_Level.html#the-paper-test)
Upon completion *`SAVE_CONFIG`*

For the bltouch/3dtouch/crtouch it is **extremely** important to do the PROBE_CALIBRATE step to configure your z-offset, regardless of what model you have used to mount the probe!

![image](https://github.com/user-attachments/assets/47415841-f915-4767-a971-01811164ee79)

**Note:** The default z-offset for BLTouch, 3dTouch and CrTouch is 0, so your prints won't stick without doing this step.

as in it will try to dig a hole into the bed.

### Timer too close and microsteps

For microprobe, bltouch, etc you cannot use more than `microsteps: 64.

### Axis Twist Compensation

Next it is highly recommended to perform axis twist compensation calibration before doing anything else, this will affect the quality of
your bed mesh, so best to do it before.

1. Home All (`G28`)
2. Run `AXIS_TWIST_COMPENSATION_CALIBRATE`
The calibration wizard will prompt you to measure the probe Z offset at a few points along the bed
Upon completion *`SAVE_CONFIG`*

**Source:** https://www.klipper3d.org/Axis_Twist_Compensation.html

### First Print

For this first print you can go and do the tuning first (PID Tuning, etc) or you can go ahead and optimise your probe z offset using baby stepping.

In fluidd the save button after you finish or cancel your print can be a bit hard to find, look for

![image](https://github.com/user-attachments/assets/2af8d5cb-091e-40df-a38c-25d43b2e6647)

## Carto Touch

**Source:** https://docs.cartographer3d.com/cartographer-probe/survey-touch

**IMPORTANT:** Please make sure that the stepper_z section has the `endstop_pin` value set to `probe:z_virtual_endstop`!  If you have inadvertently made a change to the `printer.cfg` after running the installer and somehow changed this value to something else, your probe will not trigger and your bed will experience the nozzle up close and personal, as in it will try to dig a hole into the bed.

### Timer too close and microsteps

For cartotouch you cannot use more than `microsteps: 32`, the MCU cannot handle both more microsteps and cartographer, it puts too much pressure on the system and it will throw timer too close during bed meshes.

If you really want to use more than 32 microsteps, you will need to switch to my older klipper repo with the following command:

```
/usr/data/pellcorp/k1/installer.sh --update-repo
/usr/data/pellcorp/k1/installer.sh --klipper-repo k1-carto-klipper
```

This change will persist for updates, but not for a reinstall

### Troubleshooting

https://docs.cartographer3d.com/cartographer-probe/survey-touch/survey-troubleshooting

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

### Calibration

It is a good idea to heat the nozzle to 150c for this step first!

1. Home X Y (G28 X Y)
2. Heat Nozzle to 150c (`M109 S150`) so that any filament can be removed from nozzle
3. Make sure nozzle is centred on bed
4. Enable Force Move (via the button in the UI) and move your bed plate 2-3 mm away from the nozzle 
5. Run `CARTOGRAPHER_TOUCH METHOD=manual`
Follow the [Paper Test Method](https://www.klipper3d.org/Bed_Level.html#the-paper-test)
Upon completion *`SAVE_CONFIG`*

**WARNING:** Do not use a metal feeler gauge for this step, it could interfere with calibration!!!

After the save config you have todo the CARTOGRAPHER_THRESHOLD_SCAN

**WARNING:** For this next step, it is really important to be near your printer for this step, because if there
is any issue with the printer configuration or your carto probe, its possible the nozzle will dig itself into the bed, so be hovering over that e-stop button!

1. Home All (`G28`)
2. Make sure nozzle is centred on bed
3. Heat Nozzle to 150c (`M109 S150`) so that any filament can be removed from nozzle
4. Execute `CARTOGRAPHER_THRESHOLD_SCAN MIN=500 MAX=5000 STEP=100 VERIFY_SAMPLES=50 TARGET=0.08`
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

### Axis Twist Compensation

Next it is highly recommended to perform axis twist compensation calibration before doing anything else, this will affect the quality of
your bed mesh, so best to do it before.

1. Home All (`G28`)
2. Run `AXIS_TWIST_COMPENSATION_CALIBRATE`
The calibration wizard will prompt you to measure the probe Z offset at a few points along the bed
Upon completion *`SAVE_CONFIG`*

**WARNING:** Do not use a metal feeler gauge for this step, it could interfere with calibration!!!

**Source:** https://www.klipper3d.org/Axis_Twist_Compensation.html

### First Print

For this first print you can go and do the tuning first (PID Tuning, etc) or you can go ahead and optimise your scanner_touch_z_offset using baby stepping, as documented here: https://docs.cartographer3d.com/cartographer-probe/survey-touch#first-print

In fluidd the save button after you finish or cancel your print can be a bit hard to find, look for

![image](https://github.com/user-attachments/assets/2af8d5cb-091e-40df-a38c-25d43b2e6647)

## Cartographer

**IMPORTANT:** Please make sure that the `stepper_z` section has the `endstop_pin` value set to `probe:z_virtual_endstop`!  If you have inadvertently made a change to the `printer.cfg` after running the installer and somehow changed this value to something else, your probe will not trigger and your bed will experience the nozzle up close and personal, as in it will try to dig a hole into the bed.

## Troubleshooting

https://docs.cartographer3d.com/cartographer-probe/troubleshooting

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

### Calibration

1. Move your bed plate 2-3 mm away from the nozzle 
2. On the homescreen of your web UIX, press the **`CARTO_CALIBRATE`** macro and wait for the Z offset wizard to pop up.
Follow the [Paper Test Method](https://www.klipper3d.org/Bed_Level.html#the-paper-test)
Upon completion *`SAVE_CONFIG`*

**WARNING:** Do not use a metal feeler gauge for this step, it could interfere with calibration!!!

#### Important Safety Check

While your motors are disabled, manually move the bed away from the nozzle (at least a fist away) and type into klipper’s console: **`M119`**.

If your Z endstop is `OPEN` you are safe to continue however if it is `TRIGGERED` re-do step 2 or begin troubleshooting.

3. If you have verified that your Z endstop is functioning correctly, please home all. If the nozzle crashes please e-stop the printer and re-try from step 1.

### Axis Twist Compensation

Next it is highly recommended to perform axis twist compensation calibration before doing anything else, this will affect the quality of
your bed mesh, so best to do it before.

1. Home All (`G28`)
2. Run `AXIS_TWIST_COMPENSATION_CALIBRATE`
The calibration wizard will prompt you to measure the probe Z offset at a few points along the bed
Upon completion *`SAVE_CONFIG`*

**WARNING:** Do not use a metal feeler gauge for this step, it could interfere with calibration!!!

**Source:** https://www.klipper3d.org/Axis_Twist_Compensation.html

### Bed Mesh Calibration

4. You may now run **`BED_MESH_CALIBRATE`** to produce your first mesh! Save this one complete, make any tramming adjustments you require to make the bed flat. 

**Source:** https://github.com/K1-Klipper/cartographer-klipper/blob/master/README.md

## BTT Eddy

### Calibration

1. Home XY (G28 X Y)
2. Make sure nozzle is centred on bed
3. Enable Force Move (via the button in the UI) to move your printer so that that eddy is about **20mm** above the bed
4. Run `BTT_EDDY_CALIBRATE_DRIVE_CURRENT`
5. Enable Force Move (via the button in the UI) to move bed closer to nozzle, less than 2-3mm as this makes life easier when calibrating z offset
6. Run SAVE_CONFIG

7. Home X and Y (`G28 X Y`)
8. Make sure nozzle is centred on bed
9. Enable Force Move (via the button in the UI) to move your printer so that that eddy is about **2mm** above the bed
10. Run `BTT_EDDY_CURRENT_CALIBRATE` (Triggers manual z offset calibration - paper test)
Follow the [Paper Test Method](https://www.klipper3d.org/Bed_Level.html#the-paper-test)
Upon completion *`SAVE_CONFIG`*

**WARNING:** Do not use a metal feeler gauge for this step, it could interfere with calibration!!!

### Axis Twist Compensation

Next it is highly recommended to perform axis twist compensation calibration before doing anything else, this will affect the quality of
your bed mesh, so best to do it before.

1. Home All (`G28`)
2. Run `AXIS_TWIST_COMPENSATION_CALIBRATE`
The calibration wizard will prompt you to measure the probe Z offset at a few points along the bed
Upon completion *`SAVE_CONFIG`*

**WARNING:** Do not use a metal feeler gauge for this step, it could interfere with calibration!!!

**Source:** https://www.klipper3d.org/Axis_Twist_Compensation.html

### First Print

For this first print you can go and do the tuning first (PID Tuning, etc) or you can go ahead and optimise your `probe_eddy_current btt_eddy` `z_offset` using baby stepping.

In fluidd the save button after you finish or cancel your print can be a bit hard to find, look for

![image](https://github.com/user-attachments/assets/2af8d5cb-091e-40df-a38c-25d43b2e6647)

### Bed Mesh

Now you can now run your first bed mesh:
`BED_MESH_CALIBRATE`

**Source:** https://ballaswag.github.io/blog/creality-k1-btt-eddy-guide/
**Source:** https://github.com/bigtreetech/Eddy

### Error during homing z: Eddy current sensor error

You might need to adjust your `reg_drive_current`, for more details:
https://github.com/bigtreetech/Eddy?tab=readme-ov-file#sometimes-i-get-error-during-homing-probe-eddy-current-sensor-error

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

You can use the `SHAPER_CALIBRATE` macro to run input shaping, just be sure to `SAVE CONFIG` at the end, to choose the automatically selected shaper config, be aware though that the shaper chosen might be sub-optimal due to a slight difference in vibrations between two options.  So you should probably review the output and potentially choose an alternative if it gives you higher recommended max acceleration for minimal increase in vibration.

https://www.klipper3d.org/Measuring_Resonances.html#input-shaper-auto-calibration

## Other Calibrations

**Note:** The default value for pressure advance is set to: `0.04`

Refer to https://github.com/SoftFever/OrcaSlicer/wiki/Calibration for more calibrations


This is an excellent resource for all things 3d print tuning:
https://ellis3dp.com/Print-Tuning-Guide/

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

# Updating

To update your installation with the latest fixes you should run:

```
/usr/data/pellcorp/k1/installer.sh --update-repo
/usr/data/pellcorp/k1/installer.sh --update
```

This backs up your customisations, updates all git repos, downloads new versions of any files and copies applies all changes to your
`/usr/data/printer_data/config` directory and then reapplies your customisations over the top.

Refer to [Update or Reinstall - What gets overriden](Update-or-Reinstall)

In future, it will be possible to run an update from Fluidd or Mainsail as a result of clicking the Update button in the software section, but that is not currently supported.

# Reinstalling

A reinstall is only needed if you are switching probes or one or more github repos have got into an inconsistent state.

Refer to [Update or Reinstall - What gets overriden](Update-or-Reinstall)

# Emergency Factory Reset

If the worst happens and you somehow get locked out (for instance for whatever reason the dropbear ssh session does not start or wifi config gets all screwy, it is possible to trigger a emergency factory reset.

It is very easy, you just need to create a empty file called `emergency_factory_reset` on a USB key and make sure the USB key is plugged in, then power cycle the printer, this will initiate a factory reset.

**IMPORTANT:** This factory reset method will rename the `emergency_factory_reset` to `emergency_factory_reset.old` to avoid a boot loop, so if you need to use this method again you will need to rename the file.

**IMPORTANT:** This factory reset method will **not** remove the special service file `/etc/init.d/S58factoryreset` from the k1, so if you need it you can redo a factory reset even before reinstalling.

**Note:** This method does not reset wifi or root access

# Returning to Helper Script

If you want to return to helper script, you should run a factory reset first with:

```
/etc/init.d/S58factoryreset reset
```

If you factory reset your printer after using this project, the creality stock screen will most likely show a 3002 error.  This is perfectly normal, it just means that the firmware flashed to the Nozzle, Bed and MCU is too new.  If you wish to return to stock and/or Guilouz helper, just physically restart the printer a second time and the error will go away.  If you are going to reinstall this project, you do not need to do anything, we will be replacing the stock screen with guppyscreen soon enough.

![error3002.png](image/error3002.png)
