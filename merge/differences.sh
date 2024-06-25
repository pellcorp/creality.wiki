#!/bin/bash

#
# This script generates a differences.txt between K1_Series_Klipper/src and klipper/src
# it is expected that K1_Series_Klipper is at latest and klipper is latest commit of upstream klipper
#

CURRENT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" >/dev/null 2>&1 && pwd -P)"

differences=$CURRENT_DIR/differences.txt
klipper_only=$CURRENT_DIR/klipper-only.txt
k1_only=$CURRENT_DIR/k1-only.txt

diff --brief --recursive K1_Series_Klipper/src klipper3d/src > /tmp/changes.$$.txt
sed -i 's/.*and klipper3d/differ| /g' /tmp/changes.$$.txt
sed -i 's/Only in K1_Series_Klipper/k1| /g' /tmp/changes.$$.txt
sed -i 's/Only in klipper3d/klipper| /g' /tmp/changes.$$.txt
sed -i 's/ differ//g' /tmp/changes.$$.txt
sed -i 's/\/src: /src\//g' /tmp/changes.$$.txt
sed -i 's/: /\//g' /tmp/changes.$$.txt
sed -i 's/|/:/g' /tmp/changes.$$.txt
sed -i 's/\/src/src/g' /tmp/changes.$$.txt

cat /tmp/changes.$$.txt | grep "k1:" | sed 's/k1: //g' > $k1_only
cat /tmp/changes.$$.txt | grep "klipper:" | sed 's/klipper: //g' > $klipper_only
cat /tmp/changes.$$.txt | grep "differ:" | sed 's/differ: //g' > $differences
rm /tmp/changes.$$.txt

