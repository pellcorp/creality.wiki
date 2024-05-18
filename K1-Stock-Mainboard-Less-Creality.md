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

## Probes

### Microprobe

The configuration assumes you are using this mount: https://www.printables.com/model/867527-k1-biqu-microprobe-mount-remix

### Bltouch

The configuration assumes you are using this mount: https://www.printables.com/model/666186-creality-k1-bltouch-adapter

**Note:** The configuration file assumes a bltouch is mounted on the back of the tool head, you **will** have to tweak the `bltouch.cfg` `[bed_mesh], [screws_tilt_adjust], etc` for a different mount.

### CrTouch

I don't have a crtouch, thus I can't really provide any guidance or a sample config file at this time.

# Root the printer

If you are using my image, your printer is already rooted, otherwise follow this guide:
https://guilouz.github.io/Creality-Helper-Script-Wiki/firmwares/install-and-update-rooted-firmware-k1/#enable-root-access

# Installation

## Get my repo

```
git config --global http.sslVerify false
git clone https://github.com/pellcorp/creality.git /usr/data/pellcorp
sync
```

## Emergency Factory Reset

If you are not using my image, you will need to copy the factory reset file:

```
cp /usr/data/pellcorp/k1/S51factoryreset /etc/init.d
sync
```

## Installer

There is now an installation script to do all these steps:

- Install Moonraker
- Install Nginx
- Disable creality services
- Install Fluidd and Fluidd Config
- Start moonraker and nginx
- Install Vanilla Klipper
- Install Guppyscreen
- Setup Microprobe

You can run the script:

```
/usr/data/pellcorp/k1/installer.sh
```

By default with no arguments, the installer.sh will setup for a microprobe, if you have a bltouch pass an argument to the installer.sh script as `bltouch`, so you would run:

```
/usr/data/pellcorp/k1/installer.sh bltouch
```

## Power Cycle Printer

You need to power cycle the printer at this point, its really important to verify that the nozzle MCU is still working correctly, if you have any errors at this point, do NOT proceed any further, you need to get this step working flawlessly first.

**Source:** https://github.com/K1-Klipper/installer_script_k1_and_max?tab=readme-ov-file

## Errors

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

## Warnings

If you get this warning:
![image](https://github.com/pellcorp/creality/assets/274990/d75f92e0-2cd7-4b19-afa8-7aec94a223fd)

Disable the `max_accel_to_decel` in the `[printer]` section.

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
