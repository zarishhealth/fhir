#!/bin/sh
# Build the Implementation Guide: FSH -> FHIR resources -> rendered site.
#
# Two steps, and both are needed:
#
#   1. SUSHI (Node.js) compiles the FSH under `input/fsh/` into FHIR resources.
#   2. The HL7 FHIR IG Publisher (Java) renders those resources into `output/`.
#
# Rule 14 (GOVERNANCE.md): the IG Publisher is Java. It may run HERE, or on a
# continuous-integration runner, as a build step only. It never ships: not in a
# release artefact, not in a container image, not at runtime — and never on a
# field site. Java must not be run without the maintainer's approval.
#
# Every generated tree is gitignored: `input-cache/`, `output/`, `temp/`,
# `template/` and `fsh-generated/`.
#
# Usage: scripts/build-ig.sh [sushi|publisher|all]      (default: all)
set -eu

root="$(cd "$(dirname "$0")/.." && pwd)"
cd "$root"

# Pinned so a build is reproducible. SUSHI is published on npm as `fsh-sushi`;
# the publisher release ships `publisher.jar` and its `.asc` signature.
sushi_version="3.21.1"
publisher_version="3.0.1"
publisher_sha256="2862e5455d6023f7b4b17642341d04f4fee5199daa140ceb2e01c1e75ab27ecc"

steps="${1:-all}"
case "$steps" in
all) steps="sushi publisher" ;;
sushi | publisher) ;;
*)
  echo "usage: scripts/build-ig.sh [sushi|publisher|all]" >&2
  exit 2
  ;;
esac

for step in $steps; do
  case "$step" in
  sushi)
    # Node, in-stack, not Java. It is optional on this machine.
    if command -v sushi >/dev/null 2>&1; then
      sushi="sushi"
    elif command -v npx >/dev/null 2>&1; then
      sushi="npx --yes fsh-sushi@$sushi_version"
    else
      echo "sushi: neither sushi nor npx is installed" >&2
      exit 1
    fi
    echo "==> SUSHI $sushi_version -> fsh-generated/"
    # shellcheck disable=SC2086
    $sushi . -o fsh-generated
    ;;
  publisher)
    if ! command -v java >/dev/null 2>&1; then
      echo "publisher: java is not installed (rule 14 build-time exception)" >&2
      exit 1
    fi
    jar="input-cache/publisher-$publisher_version.jar"
    mkdir -p input-cache
    if [ ! -f "$jar" ]; then
      echo "==> fetching publisher.jar $publisher_version"
      curl -fsSL -o "$jar.part" \
        "https://github.com/HL7/fhir-ig-publisher/releases/download/$publisher_version/publisher.jar"
      echo "$publisher_sha256  $jar.part" | sha256sum -c -
      mv "$jar.part" "$jar"
    fi
    echo "$publisher_sha256  $jar" | sha256sum -c - >/dev/null
    echo "==> IG Publisher $publisher_version -> output/"
    java -jar "$jar" -ig ig.ini
    ;;
  esac
done

echo "build complete. The rendered guide is in output/ (gitignored)."
