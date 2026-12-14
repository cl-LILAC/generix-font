# Reproducible container for compiling Generix CADR Mono & Generix CADR UI
# via Iosevka's parametric font engine (v34.9.2) with ttfautohint hinting.
FROM docker.io/library/node:22-slim

ARG IOSEVKA_TAG=v34.9.2

RUN apt-get update && apt-get install -y --no-install-recommends \
      ca-certificates curl git python3 ttfautohint \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /iosevka
RUN git clone --depth 1 --branch "${IOSEVKA_TAG}" https://github.com/be5invis/Iosevka.git . \
    && npm ci

WORKDIR /iosevka
