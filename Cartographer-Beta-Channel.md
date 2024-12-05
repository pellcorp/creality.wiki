# Switching to Beta

## Update to latest Simple AF

First of all, it is vital you are on the latest version of Simple AF so do this first:

```
/usr/data/pellcorp/k1/installer.sh --branch main
/usr/data/pellcorp/k1/installer.sh --update
```

## Flash Cartographer with 5.1.0

https://github.com/pellcorp/creality/wiki/Flashing-Carto-Firmware-5.1.0-on-Ubuntu

## Change cartographer.conf

Change the channel from `stable` to `dev`
Add or modify the `primary_branch` attribute and set it to `beta`

![image](https://github.com/user-attachments/assets/7ee4dc88-f80e-4291-9488-f47b44182387)

## Login to your printer and run these commands:

```
cd /usr/data/cartographer-klipper
git fetch
git switch beta
cd ~
/usr/share/klippy-env/bin/python3 -m compileall /usr/data/klipper/klippy
/etc/init.d/S56moonraker_service restart
/etc/init.d/S55klipper_service restart
```

Now you are on the beta

# Beta Calibration

**IMPORTANT:** Do NOT use `CALIBRATE_TOUCH` or `CALIBRATE_SCAN`, they are not compatible with the beta calibration process.  Please make sure to remove any scanner related config from the save config section at the bottom of printer.cfg and save and restart before re-calibrating.

It is a good idea to heat the nozzle to 150c for this step first!

1. Home X Y (G28 X Y)
2. Heat Nozzle to 150c (`M109 S150`) so that any filament can be removed from nozzle
3. Make sure nozzle is centred on bed
4. Enable Force Move (via the button in the UI) and move your bed plate 2-3 mm away from the nozzle 
5. Run `CARTOGRAPHER_CALIBRATE METHOD=manual`
Follow the [Paper Test Method](https://www.klipper3d.org/Bed_Level.html#the-paper-test)
Upon completion *`SAVE_CONFIG`*

**WARNING:** Do not use a metal feeler gauge for this step, it could interfere with calibration!!!

After the save config you have to do the cartographer threshold scan (see next)

**WARNING:** For this next step, it is really important to be near your printer for this step, because if there
is any issue with the printer configuration or your carto probe, its possible the nozzle will dig itself into the bed, so be hovering over that e-stop button!

6. Home All (`G28`)
7. Make sure nozzle is centred on bed
8. Heat Nozzle to 150c (`M109 S150`) so that any filament can be removed from nozzle
9. Execute `CARTOGRAPHER_THRESHOLD_SCAN MIN=1500 MAX=5000`
Upon completion *`SAVE_CONFIG`*

After the save config you have to do the touch calibration.   

**WARNING:** For this next step, it is really important to be near your printer for this step, because if there
is any issue with the printer configuration or your carto probe, its possible the nozzle will dig itself into the bed, so be hovering over that e-stop button!

10. Home All (`G28`)
11. Heat Nozzle to 150c (`M109 S150`) so that any filament can be removed from nozzle
12. Execute `CARTOGRAPHER_CALIBRATE`
Upon completion *`SAVE_CONFIG`*

**Note:** If this fails after 3 tries, you should check to make sure there is not filament stuck to the bottom of your nozzle!

**Note:** For the other calibrations, you were prompted to SAVE_CONFIG, for this particular calibration for whatever reason (maybe an oversight), the SAVE_CONFIG text is not output in the console after running the step, however the Save Config and Restart button at the top of Fluidd or the equivalent in Mainsail should have become active even so.

**Source:** https://docs.cartographer3d.com/cartographer-probe/survey-touch


# Switching back to Stable

## Flash Cartographer according to the normal process

https://github.com/pellcorp/creality/wiki/Flashing-Carto-Firmware-on-Ubuntu

## Change cartographer.conf

Change the channel from `dev` to `stable`
Add or modify the `primary_branch` attribute and set it to `master`

![image](https://github.com/user-attachments/assets/93d83c70-d992-4ef1-bb57-497684cd96db)

## Login to your printer and run these commands:

```
cd /usr/data/cartographer-klipper
git fetch
git switch master
cd ~
/usr/share/klippy-env/bin/python3 -m compileall /usr/data/klipper/klippy
/etc/init.d/S56moonraker_service restart
/etc/init.d/S55klipper_service restart
```

Now you are on the stable

