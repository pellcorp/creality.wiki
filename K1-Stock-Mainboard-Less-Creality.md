DRAFT DRAFT DRAFT DRAFT DRAFT DRAFT DRAFT DRAFT DRAFT DRAFT DRAFT DRAFT DRAFT DRAFT DRAFT DRAFT DRAFT DRAFT DRAFT DRAFT DRAFT DRAFT 
I NEED TO TEST THESE STEPS FIRST
DRAFT DRAFT DRAFT DRAFT DRAFT DRAFT DRAFT DRAFT DRAFT DRAFT DRAFT DRAFT DRAFT DRAFT DRAFT DRAFT DRAFT DRAFT DRAFT DRAFT DRAFT DRAFT

# What is this?

So the title of the document is a little misleading, because 
Instructions on setting up your K1 with a Microprobe (Blouch or Crtouch can work too), with guppyscreen, latest klipper and minimal gcode from creality.

Note: The instructions below are the simplest thing that could possibly work, for instance I have not included any update manager stuff for moonraker, fluidd, etc, this is a future me problem!

# Precautions

If you have physically installed your probe already, be aware that until the point where we configure it in the last few steps, the printer will be using the prtouch, this is really only an issue if you have mounted your probe on the back of your print head, if you have done that, you may actually damage it as part of the first few steps, because the printer will be doing homing and such!!

# The steps

## Factory reset

A factory reset is a must

https://guilouz.github.io/Creality-Helper-Script-Wiki/firmwares/reset-factory-settings/

## Root the printer

Rooting the printer is not optional

https://guilouz.github.io/Creality-Helper-Script-Wiki/firmwares/install-and-update-rooted-firmware-k1/#enable-root-access

## Get my repo

So I have some files locally that you can make use of without actually using my installation script directly, so lets 
get that cloned first:

```
git clone https://github.com/pellcorp/creality.git /usr/data/pellcorp
sync
```

## Install Moonraker

```
git clone https://github.com/Arksine/moonraker /usr/data/moonraker
cp S56moonraker_service /etc/init.d/
cp moonraker.conf /usr/data/printer_data/config/
tar -zxf moonraker-env.tar.gz -C /usr/data/
/etc/init.d/S56moonraker_service start
sync
```

## Install Nginx

```
cd /usr/data/k1/
tar -zxf nginx.tar.gz -C /usr/data/
cp nginx.conf /usr/data/nginx/nginx/
cp S50nginx_service /etc/init.d/
/etc/init.d/S50nginx_service start
sync
```

## Install Fluidd

Grab fluidd 1.29.1 being the latest available

```
curl -L "https://github.com/fluidd-core/fluidd/releases/download/v1.29.1/fluidd.zip" -O /usr/data/fluidd.zip
unzip -qd /usr/data/fluidd /usr/data/fluidd.zip
rm /usr/data/fluidd.zip
cp install/fluidd.cfg /usr/data/printer_data/config/
sync
```

#### Fluid Config

```
git clone https://github.com/fluidd-core/fluidd-config.git /usr/data/fluidd-config
ln -sf /usr/data/fluidd-config/fluidd.cfg /usr/data/printer_data/config/fluidd.cfg
sync
```

You need to add an include to printer.cfg:

```
[include fluidd.cfg]
```

Need to configure fluidd via the _CLIENT_VARIABLE macro, like so:

```
[gcode_macro _CLIENT_VARIABLE]
variable_use_custom_pos  : True  ; use custom park coordinates for x,y [True/False] 
variable_custom_park_x   : 215.0 ; custom x position; value must be within your defined min and max of X
variable_custom_park_y   : 205.0  ; custom y position; value must be within your defined min and max of Y
variable_custom_park_dz   : 50.0   ; custom dz value; the value in mm to lift the nozzle when move to park position
variable_park_at_cancel   : True ; allow to move the toolhead to park while execute CANCEL_PRINT [True/False]
gcode:
```

## Install Guppyscreen

The following command can be used to install guppyscreen, you will be prompted to disable creality services, you should confirm that.

```
sh -c "$(wget --no-check-certificate -qO - https://raw.githubusercontent.com/ballaswag/guppyscreen/main/installer.sh)"
```

**IMPORTANT:** Do NOT ignore errors from this installer, if it falls over, its possible it could brick your K1 if the ssh service for instance was not enabled!!!!

**Source:** https://github.com/ballaswag/guppyscreen?tab=readme-ov-file#installation--update

## Install K1 Klipper

This is a community supported fork of klipper that works on a k1 with or without a prtouch probe!

The following command will install:
```
cd /usr/data
wget --no-check-certificate https://raw.githubusercontent.com/K1-Klipper/installer_script_k1_and_max/main/installer.sh
chmod +x installer.sh
./installer.sh
```

**Source:** https://github.com/K1-Klipper/installer_script_k1_and_max?tab=readme-ov-file#how-to-use

### Fix probe timeout issue

Due to the fact the bltouch / crtouch is connected to the tool head pcb, there is the potential for a timeout to occur, its easy enough to fix this with the following command, unfortunately klipper does not expose this as a config property!

```
sed -i 's/TRSYNC_TIMEOUT = 0.025/TRSYNC_TIMEOUT = 0.050/g' /usr/share/klipper/klippy/mcu.py
```

## Remove Creality Gcode

Now we get to the fun part, getting rid of creality and enabling the use of your probe.

### Remove from printer.cfg

Comment out the following includes:

```
[include gcode_macro.cfg]
[include printer_params.cfg]
```

Comment out or remove the following sections:

- [prtouch_v2]
- [mcu leveling_mcu]
- [bl24c16f]
- [bedmesh]

### Replacements in printer.cfg

In the [stepper_z] section, replace the endstop_pin: tmc2209_stepper_z:virtual_endstop with endstop_pin: probe:z_virtual_endstop and disable the position_endstop:, so it should look like this:

```
[stepper_z]
step_pin: PB6
dir_pin: !PB5
enable_pin: !PC3
microsteps: 16
rotation_distance:8
gear_ratio: 64:20
endstop_pin: probe:z_virtual_endstop
position_max: 255
position_min: -5
```

## Additions to printer.cfg

### Microprobe Configuration

```
[output_pin probe_enable]
pin: nozzle_mcu: PA8 # Set to the control pin on your board
value: 0

[gcode_macro PROBE_DOWN]
gcode:
  SET_PIN PIN=probe_enable VALUE=1

[gcode_macro PROBE_UP]
gcode:
  SET_PIN PIN=probe_enable VALUE=0

[probe]
pin: ^!nozzle_mcu: PA9
deactivate_on_each_sample: False
x_offset: -33.0
y_offset: 0
samples: 3
samples_tolerance: 0.05
samples_tolerance_retries: 3
activate_gcode:
  PROBE_DOWN
  G4 P500
deactivate_gcode:
  PROBE_UP
```

### Fan Control Macros

The following gcode is required for support proper fan control from orcaslicer:

```
# modified from https://github.com/Guilouz/Creality-Helper-Script/blob/main/files/macros/fans-control.cfg
[gcode_macro PRINTER_PARAM]
variable_fan0_min: 25
variable_fan1_min: 50
variable_fan2_min: 180
gcode:

# modified from https://github.com/Guilouz/Creality-Helper-Script/blob/main/files/macros/fans-control.cfg
[gcode_macro M106]
gcode:
  {% set fan = 0 %}
  {% set value = 0 %}
  {% if params.P is defined %}
    {% set fan = params.P|int %}
  {% endif %}
  {% if params.S is defined %}
    {% set temp = params.S|float %}
  {% else %}
    {% set temp = 255 %}
  {% endif %}
  {% if fan == 3 %}
    {% set fan = 1 %}
  {% endif %}
  {% if temp > 0 %}
    {% if fan == 0 %}
      {% set value = (255 - printer["gcode_macro PRINTER_PARAM"].fan0_min) / 255 * temp %}
      {% set value = printer["gcode_macro PRINTER_PARAM"].fan0_min + value %}
    {% endif %}
    {% if fan == 1 %}
      {% set value = (255 - printer["gcode_macro PRINTER_PARAM"].fan1_min) / 255 * temp %}
      {% set value = printer["gcode_macro PRINTER_PARAM"].fan1_min + value %}
    {% endif %}
    {% if fan == 2 %}
      {% set value = (255 - printer["gcode_macro PRINTER_PARAM"].fan2_min) / 255 * temp %}
      {% set value = printer["gcode_macro PRINTER_PARAM"].fan2_min + value %}
    {% endif %}
  {% endif %}
  {% if value >= 255 %}
    {% set value = 255 %}
  {% endif %}
  SET_PIN PIN=fan{fan} VALUE={value}

[gcode_macro M107]
gcode:
  {% set fans = printer["gcode_macro PRINTER_PARAM"].fans|int %}
  {% if params.P is defined %}
    {% set fan = params.P|int %}
    {% if fan == 3 %}
      {% set fan = 1 %}
    {% endif %}
    SET_PIN PIN=fan{fan} VALUE=0
  {% else %}
    SET_PIN PIN=fan0 VALUE=0
    SET_PIN PIN=fan1 VALUE=0
    SET_PIN PIN=fan2 VALUE=0
  {% endif %}
```

## Custom Start, End and Cancel Print macros

Create a new file called `gcode_macros.py`, and put the following config:

```
[gcode_macro START_PRINT]
gcode:
	{% set BED_TEMP=params.BED_TEMP|default(55)|float %}
	{% set EXTRUDER_TEMP=params.EXTRUDER_TEMP|default(195)|float %}
	
	# Home the printer
	G90
	M83
	G28
	
	# Preheat the bed
	M140 S{BED_TEMP}
	M190 S{BED_TEMP}
	
	BED_MESH_CALIBRATE ADAPTIVE=1 ADAPTIVE_MARGIN=5
	
	# Heat the extruder to the desired temperature
	M104 S{EXTRUDER_TEMP}
	M109 S{EXTRUDER_TEMP}
	
	# Prime line sequence
	G92 E0				     	      # Reset Extruder
    	G0 Z2.0 F{ 50 * 60 }    	      # Move Z Axis to travel height
    	G0 X0.1 Y20 F{ 100 * 60 } 	      # Move to start position
    	G0 Z0.35 F{ 2 * 60 } 	          # Move to extrude height
    	G1 X0.1 Y200.0 F{ 50 * 60 } E15	  # Draw the first line
    	G0 X0.5 Z0.35				      # Move to side a little
    	G1 Y20 E20				          # Draw the second line
    	G1 Y195 E-1				          # Wipe
    	G1 Z5                             # Move Z Axis up to travel height
    	G1 E1           	              # De-retract
    	G92 E0				              # Reset Extruder

[gcode_macro END_PRINT]
description: End the actual running print
gcode:
  _CLIENT_RETRACT LENGTH=5
  TURN_OFF_HEATERS

  # clear pause_next_layer and pause_at_layer as preparation for next print
  SET_PAUSE_NEXT_LAYER ENABLE=0
  SET_PAUSE_AT_LAYER ENABLE=0 LAYER=0
  _TOOLHEAD_PARK_PAUSE_CANCEL {rawparams}

```

Be sure to put an `[include gcode_macros.cfg]` into your printer.cfg
