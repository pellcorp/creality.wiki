Ballaswag has been working on an alternative to my Simple AF K1 Klipper which is to completely replace user space on the K1 with a new build root, which the lot:

- Guppy Screen
- Pellcorp klipper
- moonraker
- fluidd
- mainsail
- ustreamer
- python 3.11.8
- and other goodies.

# Building

Ive actually forked the repo to use my klipper fork

```
git clone https://github.com/pellcorp/creality_k1_klipper_mod.git
cd creality_k1_klipper_mod
git submodule update --init --recursive --remote
cd submodules/buildroot && git switch k1-main && cd -
docker run -ti -v $PWD:$PWD pellcorp/k1-klipper-fw-build bash -c "cd $PWD && make sdk"
docker run -ti -v $PWD:$PWD pellcorp/k1-klipper-fw-build bash -c "cd $PWD && make guppyscreen"
```

# TODO

Currently what gets built is focused around the BTT Eddy and there are things missing from Simple AF, such as:

- supervisorctl - for allowing moonraker to restart services
- No KAMP
- No revised custom fan controls
- update manager entries for fluidd, mainsail, KAMP
- the custom_macros.cfg is out of date or has stuff that is not relevant

# References

https://discord.com/channels/1154500511777693819/1174579391037182082/1247824812370558996

