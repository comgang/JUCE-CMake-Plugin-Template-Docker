#!/usr/bin/env bash
set -e

docker build \
	--platform linux/arm64 \
	-t arm64-build-image \
	-f docker/arm64-bullseye/Dockerfile \
	docker/arm64-bullseye
