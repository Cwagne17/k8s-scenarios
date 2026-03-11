# Scenario Design Principles

## Design Targets

Each scenario should be:

- exam-aligned
- operational rather than theoretical
- solvable within `15-30` minutes
- deterministic enough to verify
- small enough to fit Killercoda runtime limits

## Choose The Right Environment

Default image selection:

- `kubernetes-kubeadm-1node`: single-cluster admin, storage, RBAC, rollout, service, and many troubleshooting tasks
- `kubernetes-kubeadm-2nodes`: scheduling, node-specific debugging, multi-node networking, and placement behavior
- `ubuntu` or `ubuntu-4GB`: use only when Kubernetes is not required for the learning objective

Prefer the smaller memory image when the task allows it.

## Instruction Style

- State the desired end state.
- Avoid step-by-step spoon-feeding unless the scenario is intentionally instructional.
- Keep intro text short.
- Use steps only when progressive verification materially improves the scenario.

## Verification

Prefer verification that inspects real state:

- resource fields
- rollout status
- pod readiness
- service reachability
- RBAC authorization checks
- network policy behavior
- logs or events only when they prove the objective

## Difficulty Calibration

Good exam practice scenarios typically involve:

- one main broken thing to fix
- one or two signals pointing to the issue
- one clean success condition

Avoid stacking many unrelated failures into a single short scenario.

## Anti-Patterns

Avoid:

- trivia-heavy instructions
- unrealistic production stories that do not affect the task
- giant multi-topic labs masquerading as a single scenario
- hidden requirements not stated in the prompt
- brittle verification tied to formatting of command output
