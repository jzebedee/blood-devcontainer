#!/bin/bash
set -euo pipefail

workspace=$(mktemp -d)
trap 'rm -rf "$workspace"' EXIT
cd "$workspace"

blood new hello
cd hello
blood check
blood test
blood build
blood run
