#!/usr/bin/env bash
# The test suite: one check per helper in calc.sh. Exit 0 all pass, 1 a failure.
set -u
cd "$(dirname "${BASH_SOURCE[0]}")" || exit 2
. ./calc.sh
fail=0
check() { if [ "$2" = "$3" ]; then echo "ok   $1"; else echo "FAIL $1: want $2, got $3"; fail=1; fi; }

check "add 2 3" 5 "$(add 2 3)"
check "sub 5 3" 2 "$(sub 5 3 2>&1)"
check "sub 3 5" -2 "$(sub 3 5 2>&1)"

exit $fail
