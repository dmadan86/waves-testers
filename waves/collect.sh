#!/usr/bin/env bash
# Decrypt a run's reports and add its token use to the ledger.
#   bash waves/collect.sh <run id>
set -euo pipefail
bash scripts/collect.sh "$1" "$HOME/.mobile-agent-testers/dmadan86_waves-testers.pem"
python waves/usage.py "runs/$1"
