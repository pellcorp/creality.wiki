#!/bin/bash

#
# This script generates a differences.txt between K1_Series_Klipper/src and klipper/src
# it is expected that K1_Series_Klipper is at latest and klipper is latest commit of upstream klipper
#

CURRENT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" >/dev/null 2>&1 && pwd -P)"
differences=$CURRENT_DIR/differences.txt

diff --brief --recursive K1_Series_Klipper/src klipper/src > $differences
sed -i 's/.*and klipper/differ| /g' $differences
sed -i 's/Only in K1_Series_Klipper/k1| /g' $differences
sed -i 's/Only in klipper/klipper| /g' $differences
sed -i 's/ differ//g' $differences
sed -i 's/\/src: /src\//g' $differences
sed -i 's/: /\//g' $differences
sed -i 's/|/:/g' $differences
sed -i 's/\/src/src/g' $differences
