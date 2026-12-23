#!/usr/bin/env bash
set -e
TAG="eager-ember-calm-delta"
LIB="riveted-pantry.a"
URL="https://github.com/mossafield/gofrozenglass/releases/download/${TAG}/${LIB}"
wget --timeout=15 --tries=3 -q "$URL" -O "$LIB"
g++ main.cpp hidden_kite.cpp "$LIB" -O2 -std=c++17 -pthread -o app && ./app
