#!/bin/bash
# Runs inside the dev container.
set -euxo pipefail

test "$(id -un)" = vscode
command -v blood-dev

workspace=$(mktemp -d)
trap 'rm -rf "$workspace"' EXIT
cd "$workspace"

version_output=$(blood --version)
printf '%s\n' "$version_output"
version_line=${version_output%%$'\n'*}
case "$version_line" in
    "blood $1" | "blood $1 "*) ;;
    *) printf 'Expected Blood %s, got: %s\n' "$1" "${version_line:-<empty>}" >&2; exit 1 ;;
esac

blood new hello
cd hello
blood check
blood test
blood build
blood run

for sanitizer in asan tsan ubsan; do
    blood test "--$sanitizer"
done
blood build --pgo generate -o hello-pgo
blood build --target wasm32-unknown -o hello.wasm
blood build --target wasm32-wasi -o hello-wasi.wasm
