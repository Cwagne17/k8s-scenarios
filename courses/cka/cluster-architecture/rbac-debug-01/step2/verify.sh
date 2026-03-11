#!/usr/bin/env bash
set -euo pipefail

if ! kubectl auth can-i --as system:serviceaccount:payments:app-support get pods -n payments | grep -qx yes; then
  echo "app-support still cannot get pods in payments"
  exit 1
fi

if ! kubectl auth can-i --as system:serviceaccount:payments:app-support list pods -n payments | grep -qx yes; then
  echo "app-support still cannot list pods in payments"
  exit 1
fi

if kubectl auth can-i --as system:serviceaccount:payments:app-support delete pods -n payments | grep -qx yes; then
  echo "app-support should not be able to delete pods"
  exit 1
fi

if kubectl auth can-i --as system:serviceaccount:payments:app-support list pods -A | grep -qx yes; then
  echo "app-support should not have cluster-wide pod listing"
  exit 1
fi

echo "RBAC is correctly restored."
