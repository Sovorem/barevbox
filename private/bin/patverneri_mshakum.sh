#!/usr/bin/env bash

# Ստուգում ենք՝ ֆայլի path-ը տրված է, թե չէ
if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <path_to_file>"
    exit 1
fi

# Կարդում ենք ֆայլը տող առ տող (header-ը բաց ենք թողնում)
tail -n +2 "$1" | while IFS= read -r line; do

    # Տողից հանում ենք ամսաթիվը
    date="${line##*,}"

    # Ամսաթվից հանում ենք տարին
    year="${date%%-*}"

    # Հին համակարգից migrate եղած (մինչև 2000թ.) պատվերները
    # ուղարկում ենք stderr, մնացածը՝ stdout
    if [ "$year" -lt 2000 ]; then
        echo "$line" >&2
    else
        echo "$line"
    fi
done
