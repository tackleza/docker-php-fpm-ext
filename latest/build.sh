#!/bin/bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"
docker pull php:8.5-fpm-alpine
docker build -t "${IMAGE_REPOSITORY:-tackleza/php-fpm-ext}:latest" -f Dockerfile ../
