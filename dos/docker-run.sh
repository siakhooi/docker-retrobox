#!/bin/bash

tempDir=../test

cd $tempDir || exit 1

readonly IMAGE_TAG=siakhooi/retrobox-dos:latest

set -x
docker run --rm -it \
    --name retrobox-dos \
    -p 6080:6080 \
    -e HOST_UID="$(id -u)" \
    -e HOST_GID="$(id -g)" \
    -v "$(pwd)":/retrobox:rw \
    "$IMAGE_TAG"
