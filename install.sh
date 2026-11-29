#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 2 ]]; then
    echo "Usage: $0 <qb-inventory-resource-folder> <ox_inventory-resource-folder>" >&2
    exit 2
fi

qb_root="$(cd -- "$1" && pwd -P)"
ox_root="$(cd -- "$2" && pwd -P)"
qb_html="$qb_root/html"
qb_images="$qb_html/images"
ox_images="$ox_root/web/images"

if [[ ! -d "$ox_images" ]]; then
    echo "OX image folder does not exist: $ox_images" >&2
    exit 1
fi

mkdir -p -- "$qb_html"

if [[ -L "$qb_images" ]]; then
    current_target="$(readlink -f -- "$qb_images")"
    if [[ "$current_target" == "$ox_images" ]]; then
        echo "Already linked: $qb_images -> $ox_images"
        exit 0
    fi
    echo "An existing link points somewhere else: $qb_images -> $current_target" >&2
    exit 1
fi

if [[ -e "$qb_images" ]]; then
    stamp="$(date +%Y%m%d-%H%M%S)"
    backup="$qb_images.backup.$stamp"
    mv -- "$qb_images" "$backup"
    echo "Moved existing images to: $backup"
fi

ln -s -- "$ox_images" "$qb_images"
echo "Created symlink: $qb_images -> $ox_images"
