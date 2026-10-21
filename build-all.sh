#!/bin/bash
set -euo pipefail

versions=(8.2-alpine 8.3-alpine 8.4-alpine 8.5-alpine latest)

for version in "${versions[@]}"; do
    (cd "$version" && bash -e build.sh)
done

for version in "${versions[@]}"; do
    (cd "$version" && bash -e push.sh)
done
