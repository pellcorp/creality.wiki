This is a bit of a scratch pad for details around getting as close to vanilla klipper as possible to work on the K1, where prtouch is not required, I have looked at the commits that were applied to k1-klipper, and the following seem like commits we might need, at least one is very likely.

# K1 Firmware files

The fw/K1 directory is for the 

# C Helper SO

The k1-klipper repository checked in a 


# Patches

## Possible Patches

- sent_time alteration in clocksync.py:
    https://github.com/Klipper3d/klipper/commit/dc3f84e3f888644294e44374452918b3272c23f9

- Add supporting def for get_pin_info to stepper.py:
    https://github.com/Klipper3d/klipper/commit/b153c0eca66ca3aa3754aecde4264afd497c0e8b

- Update homing.py to fiz self.stepper_z_sensorless_flag missing:
    https://github.com/Klipper3d/klipper/commit/44a6a3fcd17473de2a6cb095e2bea83490a04192

- Update toolhead to backfill move queue:
        https://github.com/Klipper3d/klipper/commit/4826595b4dba5962aa456fee4d2fcb41b8e95802

- noncritical mcus:
    https://github.com/Klipper3d/klipper/commit/e620de1fdacfa81528ce63bf9f0e446fd3e0e857

- support klipper mcus:
    https://github.com/Klipper3d/klipper/commit/499de9ee7e78448e61cfc9cf7e553e39c9b6dfc6
    

## Likely patches

- add patch to temp mcu for gd32 soc:
    https://github.com/Klipper3d/klipper/commit/693d1e51813c3db292e05612f1f14ea97af1bbc3

