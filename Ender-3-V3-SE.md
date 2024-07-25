I originally used this guide to get my Ender 3 V3 SE klippered with a rpi 3+ I have.
https://schnoog.eu/hobbies/3dprinting/ender-3-v3-se-klippered

## Vanilla Klipper

I decided as the auto offset needed manual tweaking anyway, I wanted to go vanilla klipper, so that is what I am running now.

## Configuration

All the config files are located here:
https://github.com/pellcorp/printers/tree/master/ender3v3se/klipper

## Filament Runout Sensor

I purchased the official kit from creality, and started off following this guide:
https://www.youtube.com/watch?v=0ZpSC0e8nKw&t=435s

However this youtube video does not correctly route the cable in the guide underneath the top bar, so I did that myself and followed the youtube guide for routing it into the electronics bay.

I had to add the following config to printer.cfg after setting this up:

```
[filament_switch_sensor FilamentSensor]
switch_pin: !PC15
pause_on_runout: True
pause_delay: 3.0
runout_gcode: PAUSE
```

## Power Blocker

Turns out the USB connection between the rpi and the main board without power blocker causes the rpi to heat up, adding a power blocker removed 5c of temp from the rpi

https://www.amazon.com.au/dp/B094FYL9QT

## Fan Shroud

I like a simplistic fan shroud, so I used this one:

https://www.printables.com/model/637754-ender-3-v3-se-lightweight-fan-shroud/comments

## RPI Mount

I created a mount for my favourite rpi case

https://www.printables.com/model/807446-ender-3-v3-se-mount-for-malolos-raspberry-pi-3-cas

## ADXL Mount

I use a kusba on my Ender 3 V1, so I created a mount for that for my V3 SE as well

https://www.printables.com/model/799562-ender-3-v3-se-kusba-accelerometer-mount

## CYD Klipper 3.5" Touch Screen

I also created a mount for a CYD Klipper touch screen

https://www.printables.com/model/799326-ender-3-v3-se-cyd-35-inch-case

## CYD Klipper 2.8" Screen

I originally was using a 2.8" screen with a stylus and have a case for that too

https://www.printables.com/model/795427-ender-3-v3-se-cyd-case

## Buck Converter to power the Rpi and Screen from the printer

I installed a buck converter and connected it to 24v output on the power supply, and power both the rpi and CYD Klipper screen, I have mounted the buck in a plastic case inside the base of the printer and routed the cables out either side of the printer.

## CYD-Klipper Access Point

To make it possible to use the printer and CYD-Klipper in my workshop and the house via ethernet, I added a hostapd based wifi access point for the CYD-Klipper screen to use, this means I don't have to worry about switching wifi networks if I move the printer.

https://www.raspberryconnect.com/projects/65-raspberrypi-hotspot-accesspoints/168-raspberry-pi-hotspot-access-point-dhcpcd-method

## Y Rods fix

I did the Creality Ender 3 V3 KE: Intro and Lightning-Fast Y Rods Fix! as found here, is obselete by the Y Axis rails conversion.

https://www.youtube.com/watch?v=XPIOSdJCF5U

## Y Axis Linear Rails

https://www.printables.com/model/694446-ender-3-v3-se-ke-d3d-y-rails

Alternative part for rear rail mount:
https://www.printables.com/model/721192

More details and bill of materials:
https://github.com/DerrickDarrell/Creality-Ender-3-V3-SE-KE/tree/main/SE%2BKE%20Y%20Rails%20Conversion

### Changes to BOM

I did not have the right bolts in a couple of cases, but I think my replacements will be fine

- Swapped M3x8mm SHCS bolts for M3x10mm BHCS + 2mm nut
- Swapped M3x14mm bolts for M3x16mm with some washers

## Stock screen via klipper

I am still considering making use of this project to be able to use the stock screen with klipper, would require creating a custom cable to go from the screen to the rpi gpio, not sure I care enough:

https://github.com/jpcurti/E3V3SE_display_klipper

## Levelling model

For dialing in z-offset and checking if the levelling is working, these models are helpful

https://www.printables.com/model/812388-official-ender-3-v3-se-bed-level-test
https://www.printables.com/model/801723-ender-3-v3-se-bed-level-v1