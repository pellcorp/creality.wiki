# Why?

DODGY AS F*** DODGY AS F*** DODGY AS F*** DODGY AS F*** DODGY AS F*** DODGY AS F*** DODGY AS F***

If you want to quickly reinstall the helper and a specific set of features, there are ways to hack the scripts with some sed and some other tweaks to be able to do this.

Of course this hack is dodgy and will break if function names, files or the internal structure of menu prompts is changed, you could always fork the Creality-Helper-Script repo and clone that instead to avoid upstream changes breaking stuff, but then you lose out on fixes and also the moonraker update manager will reference the original url anyway and you may end up in a weird state, especially if you try and run this via the menu again, so this is a very niche requirement.

I do it because I want to be able to test changes to the Probe guides I am maintaining.

# What are the changes?

## helper.sh script changes

We need to hack the helper.sh to allow us to call it with arguments which will then call a downstream script:

```
sed -i 's/^update_menu/#update_menu/g' /usr/data/helper-script/helper.sh || exit $?
sed -i 's/^main_menu/#main_menu/g' /usr/data/helper-script/helper.sh || exit $?
echo 'run $1 $2 || exit $?' >> /usr/data/helper-script/helper.sh || exit $?
```

## Individual installation scripts

Unfortunately the changes will vary, you do actually have to review each installer you want to change, here are some examples:

### Moonraker and Nginx

```
sed -i 's/install_msg.*//g' -i /usr/data/helper-script/scripts/moonraker_nginx.sh || exit $?
sed -i 's/local yn/local yn=y/g' -i /usr/data/helper-script/scripts/moonraker_nginx.sh || exit $?
# moonraker-env extraction too verbose
sed -i 's/tar -xvf/ tar -xf/g'  -i /usr/data/helper-script/scripts/moonraker_nginx.sh || exit $?
```

## Fluidd

```
sed -i 's/install_msg.*//g' -i /usr/data/helper-script/scripts/fluidd.sh || exit $?
sed -i 's/local yn/local yn=y/g' -i /usr/data/helper-script/scripts/fluidd.sh || exit $?
```

### Remove Creality Web Services

```
sed -i 's/remove_msg.*//g' -i /usr/data/helper-script/scripts/creality_web_interface.sh || exit $?
sed -i 's/local yn/local yn=y/g' -i /usr/data/helper-script/scripts/creality_web_interface.sh || exit $?
```

### KAMP

```
sed -i 's/install_msg.*//g' -i /usr/data/helper-script/scripts/kamp.sh || exit $?
sed -i 's/local yn/local yn=y/g' -i /usr/data/helper-script/scripts/kamp.sh || exit $?
sed -i 's/local yn=y_prusa/local yn_prusa=n/g' -i /usr/data/helper-script/scripts/kamp.sh || exit $?
sed -i 's/read -p.*//g' -i /usr/data/helper-script/scripts/kamp.sh || exit $?
```

## Running

```
sh /usr/data/helper-script/helper.sh install_moonraker_nginx install_menu_ui_k1
sh /usr/data/helper-script/helper.sh install_fluidd install_menu_ui_k1
sh /usr/data/helper-script/helper.sh remove_creality_web_interface install_menu_ui_k1
sh /usr/data/helper-script/helper.sh install_kamp install_menu_ui_k1
```

## Sample Script

```
wget --no-check-certificate "https://raw.githubusercontent.com/pellcorp/creality/jp_mainsail/helper/install.sh" -O install.sh
chmod 777 install.sh
```
