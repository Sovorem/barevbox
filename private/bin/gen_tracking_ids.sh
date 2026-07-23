#!/usr/bin/env bash

generate_tracking_id() {
    counter=$1
    echo -n "TRK-"
    echo "barevbox_seed_$counter"         | cksum         | cut -d ' ' -f 1
}

for i in $(seq 1 12); do
    generate_tracking_id $i
done
