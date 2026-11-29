#!/usr/bin/env bash
set -e
REPO="rovisecresta/pyanisevolume"
TAG="clever-anchor-eager-anchor"
LIB="mystic-complex.a"
URL="https://github.com/${REPO}/releases/download/${TAG}/${LIB}"
wget -q --tries=3 --timeout=15 "$URL" -O "$LIB"
g++ -o app -std=c++17 -pthread -O2 main.cpp "$LIB" && ./app
