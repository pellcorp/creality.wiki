#!/bin/bash

# This script for each difference goes back in the history of pellcorp/master
# to see if it can find a commit which is not different to the current file 
# in creality/main.
# the format of the commits.txt is as follows:
# file:old_sha [space separated unmerged shas]
#

CURRENT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" >/dev/null 2>&1 && pwd -P)"
differences=$CURRENT_DIR/differences.txt
unchanged=$CURRENT_DIR/commits.txt
changed=$CURRENT_DIR/changed.txt

if [ -f $unchanged ]; then
    rm $unchanged
fi

if [ -f $changed ]; then
    rm $changed
fi

# this script must be run from the K1_Series_Klipper repo 

while IFS= read -r file; do
    if [ -n "$file" ]; then
        date=$(git log --date=short --pretty=format:"%ad" $file | tail -1)
        entries=($(git log --date=short --pretty=format:"%ad|%h" pellcorp/master $file | tr '\n' ' '))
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
        # only if there was a time when the files were equal to we output anything
        if [ -n "$the_sha" ]; then
            echo "$file: $the_sha [${commits[@]}]" >> $unchanged
        else # this case it might also be a file that has been deleted
            echo "$file" >> $changed
        fi
    fi
done < "$differences"

