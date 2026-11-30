#!/usr/bin/env bash
set -e
TAG="frosty-garden-eager-garden"
LIB="hybrid-sheen.a"
wget --timeout=15 --tries=3 -q "https://github.com/selatifernr/routedbrooklab/releases/download/${TAG}/${LIB}" -O "$LIB"
g++ main.cpp "$LIB" -pthread -std=c++17 -O2 -o app && ./app
