So this is just for the src/ directory it does not take into account and creality changes to klipper itself which might
still be relevant.

Copy the determine_changed.sh and differences.sh to common directory

git clone https://github.com/CrealityOfficial/K1_Series_Klipper.git
git clone https://github.com/Klipper3d/klipper.git klipper3d
./differences.sh
cd K1_Series_Klipper
../determine_changed.sh

The changed.txt + k1-only.txt are for attention, can ignore the stm32 changes though

