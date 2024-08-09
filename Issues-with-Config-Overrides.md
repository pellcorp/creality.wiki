As part of mitigation efforts for config overrides I reduced what can be overridden, its all documented here:
https://github.com/pellcorp/creality/wiki/K1-Stock-Mainboard-Less-Creality#configuration-overrides

But the major things to bear in mind are:

- you cannot override any core gcode macros
- you cannot override anything in sensorless.cfg except for variables in SENSORLESS_PARAMS
- you cannot delete a section from any config file

The reason for these limitations is its currently the only way I can mitigate a basic problem with config overrides, let me try and explain.

So recently I added SENSORLESS_PARAMS gcode macro to sensorless.cfg, to allow configuration of the run current for sensorless homing.  

When users updated to latest pellcorp/creality repo, and then did a --update or --reinstall.    The config-overrides does pretty basic comparison of what files are currently deployed to `/usr/data/printer_data/config` with the source files in `/usr/data/pellcorp/k1/`

In this very simple case config-overrides generated a sensorless.cfg override which deleted the SENSORLESS_PARAMS because that gcode macro does not exist in `/usr/data/printer_data/config/sensorless.cfg` yet.   I mean this is a pretty fundamental screw up on my part.   This problem has caused other issues where I have added new macros or sections to config files that get deleted by the config overrides because  they are mistaken for local customisations.

This gets even more weird when you consider changes to existing gcode macros.  For example in sensorless.cfg and start_end.cfg, where I made minor changes to every macro in that file to integrate the btt support but also to refine the way the camera is turned on and off.  But config-overrides mistook these differences as local modifications.   

This is why I have disabled the ability to override macros to avoid my own refinements being ignored in favour of old versions of my own macros.

This is still an issue for any tweaks I make to configuration, for instance I changed the btteddy.cfg file to use my new v4 model, but anyone who already started using Simple AF with eddy, won't get those changes unless they use the `--clean-update` or `--clean-reinstall` to ignore config overrides.

I don't as yet have a solution for this.
