# Cartographer flashing with WSL

FIXME - cleanup formatting from google docs conversion

It is recommended to have WSL 2 and use Ubuntu 24.04

**If any problems contact Toggi/toggi05 on discord**

* **Before starting download ubuntu 24.04 and usbip for windows: [https://github.com/dorssel/usbipd-win/releases](https://github.com/dorssel/usbipd-win/releases)**

- Plug Carto with USB to PC
- **<span style="text-decoration:underline;">Find out if your computer reads the usb:</span>**

    Open Powershell as administrator and put in command: **usbipd list**.

    That will show you all the USBs connected to your PC. 

    The likely name for the Carto is USB Serial Device (COM5) but can be USB Serial Device (COM6). Your Carto will very likely change from USB Serial Device (COM5) to USB Serial Device (COM6) after doing the command to enable bootloader.

    Recommend to plug in the usb do **usbipd list** and then unplug and then put in the command again to find which one is the Carto.

- **<span style="text-decoration:underline;">Bind and attach the device to WSL:</span>**

    Put in command `usbipd bind --busid (the numbers you have yours at)`

    command: `usbipd attach --busid (the numbers you have) --wsl`

    **This made the USB device accessible within the WSL environment.**

* **<span style="text-decoration:underline;">Verify the device in WSL:</span>**

    In WSL type in the command: `lsusb`


    This should give you an output similar to:
![alt_text](images/image1.png "image_tooltip")

    Identify the correct path under `/dev/serial/by-id/` Using the command: **ls /dev/serial/by-id/**

    The Carto should then appear as **_usb-Cartographer(your numbers)_.**

* Then you run the command in Flashing Carto and stop after putting in the command to enable the bootloader which then changes the name of the USB.
* Now you need to go back to Powershell as administrator and do what you did before with the USB Serial Device (COM5) to now USB Serial Device (COM6)
* Go back to WSL to check if it worked with the command:** ls /dev/serial/by-id/**

    **The device should now appear as usb-katapult_stm32(and numbers).**


    indicating it had entered the** Katapult bootloader mode.**

* **<span style="text-decoration:underline;">Flashing the firmware:</span>**

    Lastly go back to Flashing Carto Firmware github and do the last command:


    **cd $HOME/carto/cartographer-klipper/firmware/v2-v3/**


    **CATAPULT_DEV=$(ls /dev/serial/by-id/usb-katapult(Your numbers))**


    **$HOME/carto/klippy-env/bin/python $HOME/carto/klipper/lib/canboot/flash_can.py -f Cartographer_USB_4_0_0_8kib_offset.bin -d $CATAPULT_DEV**