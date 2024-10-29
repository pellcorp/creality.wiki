There is no official support for Beacon at this stage and perhaps never as I very much doubt anyone is going to send me a Beacon to test, so this is just some notes to help a user.

So I would start with installing carto touch, so follow the installer:

https://github.com/pellcorp/creality/wiki/Simple-AF-Cartographer

# Beacon Git

Do not do anything after running the installer as there are manual steps required.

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

Add an `[include beacon.cfg]` to printer.cfg

You should then save the printer.cfg and power cycle your printer.

Then hopefully there are no errors and you can continue with calibrating your printer, look I have no idea if this is going to work, but theoretically it should.

https://docs.beacon3d.com/quickstart/#6-calibrate-beacon
