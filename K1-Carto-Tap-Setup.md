You need to join the beta programme to get access to https://github.com/Cartographer3D/Carto_TAP

Trying to following the instructions for setting up Carto TAP is going to lead nowhere good on a K1.   There is no point trying to use the GH client, even if you compile it yourself using MIPS, as it still does not work, but really its not required.

## Generate Classic Token

Instead you can just generate a classic token, start from here:

https://github.com/settings/tokens

Generate a classic token and in Select scopes select all of repo and admin:org read:org, it should look like this:

![image](https://github.com/user-attachments/assets/12259dcc-175e-45c8-acb6-47a5c078619a)

Generate the token and you get this back, don't click off this page as you can't see the token again after you do:
![image](https://github.com/user-attachments/assets/6fdcd03c-7790-4d21-b3d9-28da5a99546d)

## Clone Repo

And then do this clone:

```
cd /usr/data
git clone "https://pellcorp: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@github.com/Cartographer3D/Carto_TAP.git"
```

Do **not** run the install.sh, its not required, numpy is already installed into klippy-env, it is slightly older than the minimum, but it should still work fine.

## Add Moonraker Entry

You can go ahead and add the moonraker update manager section as in the original guide:

Add the following lines to your moonraker.cfg file

```
[update_manager CartographerSurveyBeta]
type: git_repo
path: ~/Carto_TAP
origin: https://github.com/Cartographer3D/Carto_TAP.git
env: ~/klippy-env/bin/python
install_script: install.sh
is_system_service: False
managed_services: klipper
requirements: requirements.txt 
info_tags:
  desc=Cartographer Survey - BETA
```

## Flashing USB Carto

TODO

## Klipper Config

TODO 

https://github.com/Cartographer3D/Carto_TAP?tab=readme-ov-file#klipper-config
