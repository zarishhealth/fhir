#!/bin/sh
# Local validation for `fhir` (GOVERNANCE.md section 6.6).
#
# This repository commits no workflows: every check runs on the machine that made
# the change. Run from anywhere:
#
#   scripts/check.sh                  # every check
#   scripts/check.sh config sushi     # only the named checks
#
# Exit code: 0 every check passed, 1 one or more failed, 2 usage error.
set -eu

root="$(cd "$(dirname "$0")/.." && pwd)"
cd "$root"

default_checks="config sushi naming reuse gitleaks"
if [ "$#" -gt 0 ]; then
  checks="$*"
else
  checks="$default_checks"
fi

builder="${BUILDER:-$(cd "$root/.." && pwd)/builder}"

failures=""
skips=""

pass() { echo "==> $1: ok"; }
fail() { echo "==> $1: FAILED" >&2; failures="$failures $1"; }
skip() { echo "==> $1: skipped ($2)"; skips="$skips $1"; }

for check in $checks; do
  case "$check" in
  config)
    # `sushi-config.yaml` is the only YAML here; ig.ini is an INI. Parse both.
    status=0
    if python3 -c 'import yaml' >/dev/null 2>&1; then
      if ! python3 -c 'import sys,yaml; yaml.safe_load(open(sys.argv[1]))' \
        sushi-config.yaml; then
        echo "    invalid YAML: sushi-config.yaml" >&2
        status=1
      fi
    else
      skip config "PyYAML is not installed"
      continue
    fi
    if ! grep -q '^\[IG\]' ig.ini; then
      echo "    ig.ini has no [IG] section" >&2
      status=1
    fi
    if [ "$status" -eq 0 ]; then pass config; else fail config; fi
    ;;
  sushi)
    # SUSHI is a Node tool (never Java). It is optional on this machine: the FSH
    # under input/fsh/ arrives with tasks F-01 to F-05.
    if [ -z "$(find input/fsh -name '*.fsh' -print -quit 2>/dev/null)" ]; then
      skip sushi "no FSH under input/fsh yet (tasks F-01 to F-05)"
    else
      sushi_version="3.21.1"
      if command -v sushi >/dev/null 2>&1; then
        sushi_command="sushi"
      elif command -v npx >/dev/null 2>&1; then
        sushi_command="npx --yes fsh-sushi@$sushi_version"
      else
        skip sushi "neither sushi nor npx is installed"
        continue
      fi
      # shellcheck disable=SC2086
      if $sushi_command . -o fsh-generated; then
        # `fsh-generated/` is gitignored; nothing generated is ever committed.
        rm -rf fsh-generated
        pass sushi
      else
        fail sushi
      fi
    fi
    ;;
  naming)
    lint="$builder/target/debug/zarish-naming-lint"
    if [ ! -x "$lint" ]; then
      skip naming "build it with: cargo build -p zarish-naming-lint (in builder)"
    elif "$lint" check --repo "$root" --name fhir \
      --config "$builder/policies/naming.toml"; then
      pass naming
    else
      fail naming
    fi
    ;;
  reuse)
    if ! command -v reuse >/dev/null 2>&1; then
      skip reuse "reuse is not installed"
    elif reuse lint; then
      pass reuse
    else
      fail reuse
    fi
    ;;
  gitleaks)
    if ! command -v gitleaks >/dev/null 2>&1; then
      skip gitleaks "gitleaks is not installed"
    elif gitleaks detect --no-git --redact --source .; then
      pass gitleaks
    else
      fail gitleaks
    fi
    ;;
  *)
    echo "unknown check: $check" >&2
    echo "known checks: $default_checks" >&2
    exit 2
    ;;
  esac
done

echo
if [ -n "$skips" ]; then
  echo "skipped:$skips"
fi
if [ -n "$failures" ]; then
  echo "failed:$failures" >&2
  exit 1
fi
echo "all checks passed"
