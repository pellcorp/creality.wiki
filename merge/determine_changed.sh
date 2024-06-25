#!/bin/bash

# This script for each difference goes back in the history of klipper3d/master
# to see if it can find a commit which is not different to the current file 
# in creality/main.
# the format of the commits.txt is as follows:
# file:old_sha [space separated unmerged shas]
#

CURRENT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" >/dev/null 2>&1 && pwd -P)"
differences=$CURRENT_DIR/differences.txt
unchanged=$CURRENT_DIR/commits.txt
changed=$CURRENT_DIR/changed.txt

origin=$(git remote get-url origin)
if [ "$origin" != "https://github.com/CrealityOfficial/K1_Series_Klipper.git" ]; then
    echo "Must be run from K1_Series_Klipper repo"
    exit 1
fi

git remote get-url klipper3d 2> /dev/null
if [ $? -ne 0 ]; then
    echo "Missing klipper3d remote - adding"
    git remote add klipper3d https://github.com/Klipper3d/klipper.git
    git fetch klipper3d
fi

if [ -f $unchanged ]; then
    rm $unchanged
fi

if [ -f $changed ]; then
    rm $changed
fi

while IFS= read -r file; do
    if [ -n "$file" ]; then
        entries=($(git log --date=short --pretty=format:"%ad|%h" klipper3d/master $file | tr '\n' ' '))
        commits=()
        the_sha=
        for entry in ${entries[@]}; do
            date=$(echo "$entry" | awk -F '|' '{print $1}')
            sha=$(echo "$entry" | awk -F '|' '{print $2}')
            diff=$(git diff $sha:$file HEAD:$file | wc -l)
            if [ $diff -gt 0 ]; then
                commits+=("$sha")
            else
                the_sha=$sha
                break;
            fi
        done
        # only if there was a time when the files were equal do we output anything
        if [ -n "$the_sha" ]; then
            echo "$file: $the_sha [${commits[@]}]" >> $unchanged
        else # this case it might also be a file that has been deleted
            echo "$file" >> $changed
        fi
    fi
done < "$differences"

