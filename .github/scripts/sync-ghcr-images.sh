#!/usr/bin/env bash
set -euo pipefail

# skopeo uses the credentials installed by docker/login-action (or docker login).
# Preserve release tags once populated.
while read -r source destination; do
    target="docker://ghcr.io/alibaba/kubeskoop/${destination}"
    if skopeo inspect --raw "${target}" >/dev/null 2>&1; then
        continue
    fi
    skopeo copy --all --preserve-digests --retry-times 3 "docker://docker.io/${source}" "${target}"
done < "$(dirname "$0")/ghcr-images.txt"
