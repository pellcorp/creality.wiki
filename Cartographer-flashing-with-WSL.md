**Installing firmware onto your cartographer is not supported by cartographer3d.com, and I don't use windows, so I cannot even test these instructions.  They were provided by Toggi and not verified by me.  I cannot be held responsible for any issues you may encounter, I provided these instructions without any guarantee they will work or won't brick your bootloader.  Using a linux computer to flash your cartographer is strongly encouraged.**

# Requirements

It is assumed you are using WSL 2 and Ubuntu 24.04

Download ubuntu 24.04 and usbip for windows: [https://github.com/dorssel/usbipd-win/releases](https://github.com/dorssel/usbipd-win/releases)

# Where can I get help?

Come on over to the pellcorp discord server, here is the invite https://discord.com/invite/2uGDzyJ3WX

The **#simple-af-carto-wsl** channel is where you can ask your questions.

You can also contact **Toggi/toggi05** on discord

# Flashing

- Plug Carto with USB to PC
- Find out if your computer reads the usb:

  Open Powershell as administrator and put in command: `usbipd list`

  That will show you all the USBs connected to your PC. 

  The likely name for the Carto is USB Serial Device (COM5) but can be USB Serial Device (COM6). Your Carto will very likely change from USB Serial Device (COM5) to USB Serial Device (COM6) after doing the command to enable bootloader.

  Recommend to plug in the usb do `usbipd list` and then unplug and then put in the command again to find which one is the Carto.

## Bind and attach the device to WSL:

    Put in command `usbipd bind --busid (the numbers you have yours at)`

    command: `usbipd attach --busid (the numbers you have) --wsl`

    This made the USB device accessible within the WSL environment.

## Verify the device in WSL:

In WSL type in the command: `lsusb`

This should give you an output similar to:
![image](https://github.com/user-attachments/assets/7c777151-d6a6-4f76-af88-63e1361a08ab)

Identify the correct path under `/dev/serial/by-id/` Using the command: `ls /dev/serial/by-id/`

The Carto should then appear as **_usb-Cartographer(your numbers)_.**

Then you run the command in Flashing Carto and stop after putting in the command to enable the bootloader which then changes the name of the USB.

Now you need to go back to Powershell as administrator and do what you did before with the USB Serial Device (COM5) to now USB Serial Device (COM6)

Go back to WSL to check if it worked with the command: `ls /dev/serial/by-id/`

The device should now appear as usb-katapult_stm32(and numbers) indicating it had entered the **Katapult bootloader mode.**

## Flashing the firmware:

    Lastly go back to Flashing Carto Firmware github and do the last command:

    `cd $HOME/carto/cartographer-klipper/firmware/v2-v3/`
    `CATAPULT_DEV=$(ls /dev/serial/by-id/usb-katapult(Your numbers))`
    `$HOME/carto/klippy-env/bin/python $HOME/carto/klipper/lib/canboot/flash_can.py -f Cartographer_USB_4_0_0_8kib_offset.bin -d $CATAPULT_DEV`
