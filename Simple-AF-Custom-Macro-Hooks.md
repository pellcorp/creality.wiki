Within Simple AF if you want to call custom a custom gcode macro you can with hooks, the following custom gcode macro hooks are supported and more can be added as needed:

- _SAF_HOMING_START - at start of homing
- _SAF_HOMING_END - at start of homing
- _SAF_START_PRINT_AFTER_G28 - After G28 is called in START_PRINT
- _SAF_BED_MESH_START - Start of bed mesh calibrate
- _SAF_BED_MESH_END - End of bed mesh calibrate

So the way this works is you define your own custom config file (make sure it has a `.cfg` file extension), and add it to printer.cfg like so:

```
[include MyCustomMacros.cfg]
```

**Note:** It does not need to be called `MyCustomMacros.cfg`, you can call it whatever you like, but it must end with `.cfg` and it must be saved directly in the config directory, **not** a sub-directory!

Your config file should implement as many of the above macros as you want to, you do **not** need to implement them all, so for example if you want wanted to do something after G28 in START_PRINT, you file might look like:

```
[gcode_macro _SAF_START_PRINT_AFTER_G28]
gcode:
   RESPOND TYPE=command MSG='I am getting called after G28'
```
