# Base is arch-specific (homeassistant/amd64-addon-otbr vs aarch64-addon-otbr).
# CI passes ARCH=amd64 / ARCH=aarch64 per platform, then stitches a multi-arch manifest.
# Renovate bumps ARG VERSION (and upstream_version.txt) when HA publishes a new OTBR app.
#
# renovate: datasource=docker depName=homeassistant/amd64-addon-otbr versioning=docker
ARG VERSION=3.3.0@sha256:8c5875964a28e32f354ea9b29f4a9a8bf1629d8f089140b4b99267f1e4c6614d
ARG ARCH=amd64
FROM docker.io/homeassistant/${ARCH}-addon-otbr:${VERSION}

COPY rootfs /
