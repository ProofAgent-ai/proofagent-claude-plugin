#!/bin/sh
# Runs the plugin's tests. They live outside the plugin's folder, so nobody who installs the plugin gets them;
# `claude plugin test` needs them inside, so this works on a copy.
set -eu
root=$(cd "$(dirname "$0")/.." && pwd)
copy=$(mktemp -d)
trap 'rm -rf "$copy"' EXIT
mkdir -p "$copy/proofagent"
cp -R "$root/plugins/proofagent/." "$copy/proofagent/"
cp "$root/tests/register.test.ts" "$copy/proofagent/hooks/"
claude plugin test "$copy/proofagent"
