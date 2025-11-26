#!/bin/bash

readonly DOCKERFILE=./Dockerfile
readonly IMAGE_TAG=siakhooi/retrobox-dos:latest
readonly WORKING_DIR=.

set -ex
docker build -f "$DOCKERFILE" -t "$IMAGE_TAG" "$WORKING_DIR"
