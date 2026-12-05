#!/usr/bin/env bash
# The checks CI runs, in the same order. Run before every push: ./verify.sh
# CI calls this too, so both stay identical. (The bash 4.0 job stays in CI:
# it needs docker.)
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

shellcheck --version | sed -n 2p
shellcheck ls-colours-config.sh tests/run.sh verify.sh
shellcheck -s bash -e SC2148,SC2034,SC2154 tests/t-*.sh
bash tests/run.sh --json
