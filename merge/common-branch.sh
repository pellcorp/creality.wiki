#!/bin/bash

# determine if two branches have a commit in common for a file

CURRENT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" >/dev/null 2>&1 && pwd -P)"
differences=$CURRENT_DIR/differences.txt
unchanged=$CURRENT_DIR/commits.txt
changed=$CURRENT_DIR/changed.txt

creality_branch=creality/main
klipper_branch=klipper3d/master
file=$1

if [ $# -ne 1 ]; then
    echo "Usage: <relative filename>"
    exit 1
fi

git remote get-url klipper3d 2> /dev/null
if [ $? -ne 0 ]; then
    echo "Missing klipper3d remote!"
    exit 1
fi

git remote get-url creality 2> /dev/null
if [ $? -ne 0 ]; then
    echo "Missing creality remote!"
    exit 1
fi

entries=($(git log --date=short --pretty=format:"%h" $creality_branch $file | tr '\n' ' '))
for entry in ${entries[@]}; do
    branches=($(git branch -r --contains $entry | grep -v "\->" | sed 's/\s//g' | tr '\n' ' '))
    for branch in ${branches[@]}; do
        if [ "$branch" = "$klipper_branch" ]; then
            echo "$file:$entry:$branch"
            break 2;
        fi
    done
done

