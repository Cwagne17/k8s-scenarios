# CKA Blueprint

This repository uses the following CKA domain breakdown as the working blueprint for scenario development.

## Weighting

- Storage: `10%`
- Troubleshooting: `30%`
- Workloads & Scheduling: `15%`
- Cluster Architecture, Installation & Configuration: `25%`
- Services & Networking: `20%`

## Domains And Scenario Ideas

### Storage

Core topics:

- implement storage classes and dynamic volume provisioning
- configure volume types, access modes, and reclaim policies
- manage persistent volumes and persistent volume claims

Scenario directions:

- troubleshoot a PVC stuck in `Pending`
- choose or correct a `StorageClass`
- recover workload access after a PVC misconfiguration
- inspect reclaim policy effects after deleting a claim

### Troubleshooting

Core topics:

- troubleshoot clusters and nodes
- troubleshoot cluster components
- monitor cluster and application resource usage
- manage and evaluate container output streams
- troubleshoot services and networking

Scenario directions:

- recover a broken control plane component manifest
- identify why a workload is not becoming `Ready`
- trace failed service routing using endpoints and labels
- debug node pressure, taints, or kubelet symptoms
- investigate logs, events, and resource saturation

### Workloads & Scheduling

Core topics:

- understand deployments and rolling updates/rollbacks
- use ConfigMaps and Secrets to configure applications
- configure workload autoscaling
- understand self-healing deployment primitives
- configure pod admission and scheduling

Scenario directions:

- repair a failed rollout and perform rollback
- force workloads onto or away from labeled nodes
- tune probes, requests, and limits to restore stability
- wire a Deployment to config supplied by ConfigMap or Secret

### Cluster Architecture, Installation & Configuration

Core topics:

- manage RBAC
- prepare infrastructure for cluster installation
- create and manage clusters with kubeadm
- manage cluster lifecycle
- implement highly available control plane
- use Helm and Kustomize
- understand CNI, CSI, CRI, and related extension points
- understand CRDs and operators

Scenario directions:

- fix an RBAC permission path for an operator account
- investigate a kubeadm bootstrap or join issue
- use Kustomize or Helm to install a required component
- inspect cluster extension interfaces in a broken environment

### Services & Networking

Core topics:

- pod connectivity
- network policies
- ClusterIP, NodePort, LoadBalancer, and endpoints
- Gateway API and Ingress traffic management
- ingress controllers and ingress resources
- CoreDNS

Scenario directions:

- restore service connectivity caused by selector mismatch
- implement or fix a NetworkPolicy
- debug DNS resolution inside a pod
- repair an ingress route or Gateway resource path

## Current Versioning Guidance

Killercoda Kubernetes images transition from `1.34` to `1.35` on `2026-03-21`.

Author scenarios to avoid brittle assumptions tied to a patch-specific behavior unless that behavior is itself the learning objective.
