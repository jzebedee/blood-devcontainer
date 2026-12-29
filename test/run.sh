#!/bin/bash
# Usage: test/run.sh IMAGE_VARIANT BLOOD_VERSION
# Starts the template with the given image tag and tests Blood inside it.
set -euo pipefail

variant=$1
version=$2
root=$(cd "$(dirname "$0")/.." && pwd)
devcontainer="$root/node_modules/.bin/devcontainer"
workspace=$(mktemp -d)
label="blood-devcontainer-test=$$"

cleanup() {
    docker ps -aq --filter "label=$label" | xargs -r docker rm -f >/dev/null
    rm -rf "$workspace"
}
trap cleanup EXIT

cp -R "$root/src/blood/.devcontainer" "$workspace/"
sed -i "s/\${templateOption:imageVariant}/$variant/" "$workspace/.devcontainer/devcontainer.json"
cp "$root/test/blood/test.sh" "$workspace/"

"$devcontainer" up --workspace-folder "$workspace" --id-label "$label"
"$devcontainer" exec --workspace-folder "$workspace" --id-label "$label" bash test.sh "$version"
