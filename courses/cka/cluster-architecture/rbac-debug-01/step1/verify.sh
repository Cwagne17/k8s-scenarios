#!/usr/bin/env bash
set -euo pipefail

if kubectl auth can-i --as system:serviceaccount:payments:app-support list pods -n payments | grep -qx yes; then
  echo "The access problem is already fixed. Move to the next step."
  exit 0
fi

echo "The support identity still cannot list pods in payments."
exit 1
