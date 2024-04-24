This page will describe the steps I applied in order to remove as much of the creality crap as I could, my current configuration has no creality gcode at all and disables a bunch of services to lighten the processor load of the anemic processor on the k1.

**WARNING:** This page is not a step by step guide, its more of a document to share what I did, and perhaps you might find inspiration for your own journey, certainly it is not a good idea to run this script blind, as there is the possibility of bricking your printer by failing to setup the ssh service to restart, and if you also screw up starting guppyscreen or moonraker, you can't even recover from the lack of ssh by using the command line gcode plugin.

The process to achieve this requires the following:

- Root the printer
- install moonraker and nginx
- update klipper to use the https://github.com/k1-klipper/klipper fork
- install fluid
- install guppyscreen
- remove creality print web service and configure fluidd on the default port
- disable a bunch of services including the master-server which can kill your printer within 10k hours due to excessive writes to the flash storage (this was not the reason I did the change, but a recent post to reddit highlights the master-server hammering flash storage with thousands of log messages per hour)

I do this all via my installation script: https://github.com/pellcorp/printers/blob/master/k1/install.sh

# Root the printer

Rooting the printer is not optional

https://guilouz.github.io/Creality-K1-Series/firmwares/install-and-update-rooted-firmware/#enable-root-access

# Install moonraker, nginx and fluidd

Originally I did this via Guilouz script, but now I do it via my installation script



TODO - lots of steps to document!

# References

- https://www.reddit.com/r/crealityk1/comments/1c9nqem/massive_amount_of_writes_to_the_internal_emmc/
