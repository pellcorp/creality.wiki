As part of mitigation efforts for config overrides I reduced what can be overridden, its all documented here:
https://github.com/pellcorp/creality/wiki/K1-Stock-Mainboard-Less-Creality#configuration-overrides

But the major things to bear in mind are:

- you cannot override any core gcode macros
- you cannot override anything in sensorless.cfg except for variables in SENSORLESS_PARAMS
- you cannot delete a section from any config file - this may be adjusted to allow deleting sections from printer.cfg, but to date ive not seen a use case for supporting it.

The reason for these limitations is its currently the only way I can mitigate a basic problem with config overrides, let me try and explain.

So recently I added SENSORLESS_PARAMS gcode macro to allow configuration of the run current for sensorless homing.  

So users updated to latest pellcorp/creality repo, and then proceeded to do a --update.    Simple AF does pretty basic comparison of what files are currently deployed to /usr/data/printer_data/config with the source files in /usr/data/pellcorp/k1/

So in this very simple case Simple AF actually generated a sensorless.cfg override which deleted the SENSORLESS_PARAMS because it does that gcode macro does not exist in /usr/data/printer_data/config.   I mean this is a pretty fundamental screw up on part.   And this problem has caused other issues where I have added new macros or sections to config files they get deleted by the overrides because Simple AF mistakes them for customisations.

This gets even more weird when you consider changes to existing gcode macros, specifically in sensorless.cfg this time.    I made minor changes to every macro in that file to integrate the btt support but also to refine the way the camera is turned on and off, but Simple AF mistook these differences as local modifications.   So this is why I have disabled the ability to override macros to avoid my own refinements being ignored in favour of old versions of my own macros.   I don't as yet have a solution for this.

This is still an issue for any tweaks I make to configuration, for instance I changed the btteddy.cfg file to use my new model, but anyone who already started using Simple AF with eddy, won't get those changes unless they use the `--clean-update` or `--clean-reinstall` to ignore config overrides.    I don't as yet have a solution for this.