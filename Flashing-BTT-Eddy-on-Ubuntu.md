**THIS IS A RISKY OPERATION YOU COULD EASILY BRICK YOUR BTT EDDY**

It is really important that you update the firmware on your eddy before doing an installation, otherwise the serial config will be wrong.

# On Windows or Linux Desktop

Flashing the btt eddy is really easy, there is no need to have a Live USB or anything, all you need is the btteddy.uf2 file from https://github.com/pellcorp/klipper/blob/master/fw/K1/btteddy.uf2.

# On K1

So by default when connecting the btt eddy to the K1, `lsusb` will report:

```
Bus 001 Device 099: ID 1d50:614e OpenMoko, Inc. USB2.0 Hub
```

This means it is not in boot mode and you cannot flash any firmware to it.  You need to hold down the boot button and re-connect your btt eddy to your K1, you will know this worked if you type `lsusb` and see:

```
Bus 001 Device 101: ID 2e8a:0003  USB2.0 Hub
```
Once this has happened you will be able to copy the btteddy.uf2 file to the eddy via this command:

```
wget --no-check-certificate https://raw.githubusercontent.com/pellcorp/klipper/master/fw/K1/btteddy.uf2 -O /tmp/btteddy.uf2
cp /tmp/btteddy.uf2 /tmp/udisk/sda1/
```

If you check `lsusb` again, it should have switched back to:

```
Bus 001 Device 102: ID 1d50:614e OpenMoko, Inc. USB2.0 Hub
```

# Flashing

## Connecting in BOOTSEL mode

You need to connect your btt eddy to your computer in BOOTSEL mode, you do this by disconnecting the eddy usb **or eddy duo**, and then push and hold boot button on Eddy (It's next to where the cable plugs in) and at the same time, plug in the cable to your computer.

On windows or a Linux Desktop if you successfully connected the eddy in bootsel mode, it will be mounted as a new drive on your computer.

## Flashing btteddy.uf2 file

Copy the btteddy.uf2 file across to the btt eddy drive, it should automatically flash the eddy and disconnect for you.

Once this is done go ahead and reconnect your eddy to your K1.
