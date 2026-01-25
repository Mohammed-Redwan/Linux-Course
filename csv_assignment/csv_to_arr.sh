#!/bin/bash
file=$1
lines=$(wc -l < $file)
col1=($(cut -d "," -f 1 $file))
col2=($(cut -d "," -f 2 $file))
col3=($(cut -d "," -f 3 $file))

while [[ $lines -gt 0 ]]
do
    lines=$(($lines - 1))
    echo ${col1[$lines]} ${col2[$lines]} ${col3[$lines]}
done
