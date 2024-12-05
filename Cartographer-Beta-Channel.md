# Switching to Beta

# CURRENTLY SWITCHING TO THE BETA CHANNEL MAY CAUSE SOFT BRICK OF YOUR PRINTER REQUIRING AN EMERGENCY FACTORY RESET.

- Step 1 - change cartographer.conf

Change the channel from `stable` to `dev`
Add or modify the `primary_branch` attribute and set it to `beta`

![image](https://github.com/user-attachments/assets/7ee4dc88-f80e-4291-9488-f47b44182387)

- Step 2 - login to your printer and run these commands:

```
cd /usr/data/cartographer-klipper
git fetch
git switch beta
cd ~
/usr/share/klippy-env/bin/python3 -m compileall /usr/data/klipper/klippy
/etc/init.d/S56moonraker_service restart
/etc/init.d/S55klipper_service restart
```

Now you are on the beta

# Switching to Stable

- Step 1 - change cartographer.conf

Change the channel from `dev` to `stable`
Add or modify the `primary_branch` attribute and set it to `master`

![image](https://github.com/user-attachments/assets/93d83c70-d992-4ef1-bb57-497684cd96db)

- Step 2 - login to your printer and run these commands:

```
cd /usr/data/cartographer-klipper
git fetch
git switch master
cd ~
/etc/init.d/S56moonraker_service restart
/etc/init.d/S55klipper_service restart
```

Now you are on the stable
