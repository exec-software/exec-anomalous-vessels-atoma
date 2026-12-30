#!/usr/bin/env bash
# Copyright (C) MMVIII - MMXXVI Execute Software.  All rights reserved.
# SPDX-License-Identifier: MIT
set -euo pipefail
umask 077
export LC_ALL=C
if [[ $# != 1 || ( $1 != verify && $1 != tests ) ]]; then
    echo 'Usage: scripts/atoma.sh verify|tests' >&2
    exit 2
fi
root=$(cd "$(dirname "$0")/.." && pwd)
sdk=${NIL_SDK:-"$root/.execute/djinn-runtime/nil-sdk/bin"}
if [[ ! -x $sdk/nilcompiler || ! -x $sdk/nilinterpreter || ! -d $sdk/nilstd ]]; then
    echo 'Set NIL_SDK to the directory containing nilcompiler, nilinterpreter and nilstd/.' >&2
    exit 1
fi
work=$(mktemp -d "${TMPDIR:-/tmp}/vessels-atoma.XXXXXXXX")
trap 'rm -r -- "$work"' EXIT
if [[ $1 == verify ]]; then
    entry="$root/code/main.ny"
    expected='Atoma identity and offline status verified'
else
    entry="$root/tests/atoma.ny"
    expected='Atoma identity and connection state verified'
fi
"$sdk/nilcompiler" --quiet --no-bundle -I "$sdk/nilstd" -o "$work/atoma.nil" \
    "$entry" "$root/code/vessels/atoma.ny"
"$sdk/nilinterpreter" --no-ai --strict-bounds --memory-mode=safe "$work/atoma.nil" \
    > "$work/result"
grep -Fx "$expected" "$work/result"
