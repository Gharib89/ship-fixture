#!/usr/bin/env bash
# Local gate, to ship's local-gate contract: the test suite plus a gitleaks scan.
#   scripts/local-gate.sh [--small <node>] [--base <ref>]
# stdout: {"verdict","base","lane","gates":{"tests","secrets"}}
# exit:   0 pass · 1 a gate failed or is unavailable · 2 tooling
set -uo pipefail
small="" base=""
while [ $# -gt 0 ]; do
  case $1 in
    --small) [ $# -ge 2 ] || { printf '{"error":"--small needs a test node"}\n'; exit 2; }; small=$2; shift 2 ;;
    --base)  [ $# -ge 2 ] || { printf '{"error":"--base needs a ref"}\n'; exit 2; }; base=$2; shift 2 ;;
    -h|--help) echo 'usage: scripts/local-gate.sh [--small <node>] [--base <ref>]'; exit 0 ;;
    *) printf '{"error":"unknown flag: %s"}\n' "$1"; exit 2 ;;
  esac
done
cd "$(git rev-parse --show-toplevel)" || exit 2
base=${base:-origin/HEAD}
lane=full; [ -z "$small" ] || lane=small
tests=pass; ./test.sh >&2 || tests=fail
if ! command -v gitleaks >/dev/null; then secrets=unavailable
elif gitleaks git --no-banner --log-opts="$base..HEAD" . >&2; then secrets=pass
else secrets=fail; fi
verdict=pass
case "$tests $secrets" in *fail*) verdict=fail ;; *unavailable*) verdict=unavailable ;; esac
printf '{"verdict":"%s","base":"%s","lane":"%s","gates":{"tests":"%s","secrets":"%s"}}\n' "$verdict" "$base" "$lane" "$tests" "$secrets"
[ "$verdict" = pass ]
