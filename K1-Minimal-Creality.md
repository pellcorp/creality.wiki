This page will describe the steps I applied in order to remove as much of the creality crap as I could, my current configuration has no creality gcode at all and disables a bunch of services to lighten the processor load of the anemic processor on the k1.

**WARNING:** This page is not a step by step guide, its more of a document to share what I did, and perhaps you might find inspiration for your own journey, certainly it is not a good idea to run this script blind, as there is the possibility of bricking your printer by failing to setup the ssh service to restart, and if you also screw up starting guppyscreen or moonraker, you can't even recover from the lack of ssh by using the command line gcode plugin.

The process to achieve this requires the following:

- install guppyscreen
- remove creality print web service and configure fluidd on the default port
- disable a bunch of creality services to give the anemic main board a bit of breathing room

I do this all via my installation script: https://github.com/pellcorp/printers/blob/master/k1/install.sh

# Root the printer

Rooting the printer is not optional

https://guilouz.github.io/Creality-K1-Series/firmwares/install-and-update-rooted-firmware/#enable-root-access

# Install moonraker, nginx and fluidd

I have customised stuff from Guilouz to fit my needs, refer to `install_moonraker` and `install_fluid` functions in my install.sh script.

# Install K1 Klipper

The https://github.com/k1-klipper/klipper is an mostly up to date with vanilla klipper version of klipper that also includes
creality specific code.

Refer to the `install_klipper` function in my install.sh script.   This actually uses a pellcorp fork of my K1-Klipper, because I wanted to make sure as part of my automated installation script that I don't install a later version of klipper that might be incompatible.   My fork also applies the bltouch TRSYNC_TIMEOUT hack to `/usr/share/klipper/klippy/mcu.py`.   In my fork I also delete the prtouch so and related python files just to make sure they are not loaded.

I could actually switch to a version of vanilla klipper at the same feature level as the K1-Klipper, because I already installed the latest nozzle firmware, but for now that seems like extra work for no reason, especially when I plan to update my nozzle mcu to use the katapult boot loader and use vanilla klipper at some point in the future.

## Flashing Nozzle MCU with updated version of klipper

All firmware flashed to nozzle mcu must be built using the https://github.com/CrealityOfficial/K1_Series_Klipper.  

The MCU must be updated any time there is a change in interface between Klipper C code that is flashed to MCUs and the python code of klippy.

The creality bootloader deployed to the nozzle mcu validates that the firmware being flashed is built from the k1 version of klipper.  

This means that whenever changes to upstream klipper are incompatible with Creality's version of klipper, there is a painful process to cherry
pick any C code over to creality version of klipper and then build the firmware using make menuconfig, this can only work 
for so long before its impossible to accomplish.

The mcu_update service that runs as part of the K1 checks the klipper fw directory for any newer versions of firmware and automatically flashes the relevant MCU, this is what happens initially when you migrate from using Creality Klipper to the K1-Klipper github repo.

## Future Vanilla klipper

https://discord.com/channels/1154500511777693819/1217873195424813177

I am planning to migrate my k1 to pure vanilla klipper.   I would need to update the nozzle mcu with a new boot loader, which I have not got to as yet, and disable the mcu_update service as well.

# Guppy Screen

I then install guppy screen because I wanted to disable a bunch of creality services, mostly to give the anemic CPU some head room, but also because the master-service at least generates a lot of logs that could shorten the life of the flash storage.   I don't need to use creality print or creality cloud either.

Refer to `install_guppyscreen` function in my install.sh script.

# References

A recent post to reddit highlights the master-server hammering flash storage with thousands of log messages per hour:
https://www.reddit.com/r/crealityk1/comments/1c9nqem/massive_amount_of_writes_to_the_internal_emmc/
