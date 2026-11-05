#!/bin/bash

iface=$(ip route show default | awk '/default/ {print $5; exit}')

if [[ -z "$iface" ]]; then
    echo "disconnected"
elif [[ -d "/sys/class/net/$iface/wireless" ]]; then
    link_info=$(iw dev "$iface" link)
    dbm=$(echo "$link_info" | awk '/signal:/ {print $2}')
    ssid=$(echo "$link_info" | awk '/SSID:/ {print $2}')

    pct=$(( (dbm + 100) * 2 ))
    (( pct < 0 )) && pct=0
    (( pct > 100 )) && pct=100

    echo "${pct}% [${ssid}]"
else
    echo "eth: ${iface}"
fi
