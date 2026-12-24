#!/usr/bin/env bash
# Integer arithmetic helpers, sourced by test.sh.

add() { echo $(( $1 + $2 )); }

sub() { echo $(( $1 - $2 )); }
