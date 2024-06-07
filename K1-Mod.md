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
cd submodules/buildroot && git switch k1-main
docker run -ti -v $PWD:$PWD pellcorp/k1-klipper-fw-build bash -c "cd $PWD && make sdk"
docker run -ti -v $PWD:$PWD pellcorp/k1-klipper-fw-build bash -c "cd $PWD && make guppyscreen"
```

# References

https://discord.com/channels/1154500511777693819/1174579391037182082/1247824812370558996

