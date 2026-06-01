#!/bin/bash
birth_install=$(stat -c %W / 2>/dev/null)

if [ "$birth_install" -le 0 ]; then
    echo "unknown"
    exit
fi

current=$(date +%s)
days=$(( (current - birth_install) / 86400 ))

echo "$days days"
