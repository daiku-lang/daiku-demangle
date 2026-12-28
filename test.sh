#!/bin/sh
# Verify the output for names in a text and in an argument.
set -eu
cd "$(dirname "$0")"
dub build --compiler="${1:-ldc2}"

check()
{
    if [ "$1" != "$2" ]
    then
        echo "expected: $2"
        echo "actual:   $1"
        exit 1
    fi
}

check "$(./daiku-demangle DkN2rxN5valid)" "rx.valid"
check "$(echo 'slack of DkN2rxN5valid: 1.5 ns' | ./daiku-demangle)" "slack of rx.valid: 1.5 ns"
check "$(echo 'unchanged' | ./daiku-demangle)" "unchanged"
echo PASS
