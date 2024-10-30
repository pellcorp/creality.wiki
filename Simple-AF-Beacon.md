There is no official support for Beacon at this stage and perhaps never as I very much doubt anyone is going to send me a Beacon to test, so this is just some notes to help a user.

So I would start with installing carto touch, so follow the installer:

https://github.com/pellcorp/creality/wiki/Simple-AF-Cartographer

# Beacon Mount

Depending on the mount used, before doing anything else after installation you must change the `[stepper_y]` `max_position` to avoid damaging the beacon when homing or doing bed meshes.   The default rear mount of the beacon shows it probably reduces usable y by at least 25mm, so for a k1 max you should reduce the value from 306 to 281.

# Beacon Git

Do not do anything from that Cartographer guide after running the installer as there are manual steps required, that are described here.

So after running the installer lets add beacon like so:

```
git clone https://github.com/beacon3d/beacon_klipper.git /usr/data/beacon-klipper
ln -s "/usr/data/beacon-klipper/beacon.py" "/usr/data/klipper/klippy/extras/beacon.py"
echo "klippy/extras/beacon.py" >> "/usr/data/klipper/.git/info/exclude"
```

**IMPORTANT:** The `install.sh` mentioned by the beacon docs will not work, so please do not try it, just run the steps I have noted here.

# Configure Beacon

Remove the following includes from printer.cfg:

- `[include cartotouch.cfg]`
- `[include cartographer_macro.cfg]`
- `[include cartographer_calibrate.cfg]`

Remove the entire `[scanner]` section from printer.cfg

Add an `[include beacon.cfg]` to printer.cfg and save it (but don't restart yet)

Add a new file called `beacon.cfg` to your config directory with the following contents:

```
[beacon]
serial: /dev/serial/by-id/usb-Beacon_Beacon_RevD_<..addyourserial..>-if00
x_offset: -20 # update with offset from nozzle on your machine
y_offset: 0 # update with offset from nozzle on your machine
mesh_main_direction: x
mesh_runs: 2
```

You will need to replace the `/dev/serial/by-id/usb-Beacon_Beacon_RevD_<..addyourserial..>-if00` with the actual serial that you get by connecting your beacon to your K1.

## Finding the serial ID

Find the serial device for the beacon, from the command line:

```
ls /dev/serial/by-id/usb-usb-Beacon_Beacon*
```

Then replace the line from beacon.cfg:

```
serial: /dev/serial/by-id/usb-Beacon_Beacon_RevD_<..addyourserial..>-if00  # change this line to have your beacon id.
```

So it should then look something like:

```
serial: /dev/serial/by-id/usb-Beacon_Beacon_RevD_614e_160020001343303856303820-if00
```

You should then save the beacon.cfg and power cycle your printer.

# Calibration

Then hopefully there are no errors and you can continue with calibrating your printer, look I have no idea if this is going to work, but theoretically it should.

https://docs.beacon3d.com/quickstart/#6-calibrate-beacon

# Printing

I think the existing START_PRINT macro will work for printing but I cannot be certain.   You do need to make sure your slicer has the right gcode configured as documented here:
https://github.com/pellcorp/creality/wiki/Simple-AF-Cartographer#slicer-settings
