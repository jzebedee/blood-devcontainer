#!/bin/bash
# Runs inside the dev container.
set -euxo pipefail

test "$(id -un)" = vscode
command -v blood-dev

workspace=$(mktemp -d)
trap 'rm -rf "$workspace"' EXIT
cd "$workspace"

blood --version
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
