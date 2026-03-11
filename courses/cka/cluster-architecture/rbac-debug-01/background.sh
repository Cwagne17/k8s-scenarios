#!/usr/bin/env bash
set -euo pipefail

kubectl create namespace payments --dry-run=client -o yaml | kubectl apply -f -
kubectl -n payments create deployment api --image=nginx --replicas=2 --dry-run=client -o yaml | kubectl apply -f -

kubectl create serviceaccount app-support --namespace payments --dry-run=client -o yaml | kubectl apply -f -

cat <<'YAML' | kubectl apply -f -
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata:
  name: pod-reader-broken
  namespace: payments
rules:
- apiGroups: [""]
  resources: ["configmaps"]
  verbs: ["get", "list"]
YAML

cat <<'YAML' | kubectl apply -f -
apiVersion: rbac.authorization.k8s.io/v1
kind: RoleBinding
metadata:
  name: app-support-access
  namespace: payments
subjects:
- kind: ServiceAccount
  name: app-support
  namespace: payments
roleRef:
  apiGroup: rbac.authorization.k8s.io
  kind: Role
  name: pod-reader-broken
YAML
