# Kubernetes Certification Scenarios

Open source Killercoda-compatible courses and scenarios for practicing CNCF certification objectives, starting with the Linux Foundation Certified Kubernetes Administrator (CKA).

## Scope

This repository is organized to support:

- Exam-aligned scenario authoring for `CKA`, with room to expand into `CKAD`, `CKS`, and related tracks.
- Killercoda/Katacoda-compatible scenario packaging.
- AI-assisted scenario generation with repository steering via [`AGENTS.md`](AGENTS.md).
- Reusable templates, authoring guidance, and course structure.

## Repository Layout

- [`AGENTS.md`](AGENTS.md): repository-level steering for AI agents working in this repo.
- [`docs/steering`](docs/steering): exam blueprints, authoring rules, and AI generation guidance.
- [`templates/killercoda`](templates/killercoda): reusable scenario skeleton files.
- [`courses/cka`](courses/cka): CKA course content and scenario directories.

## Starting Point

The first target is CKA. The current structure follows these domains:

- Cluster Architecture, Installation & Configuration: `25%`
- Troubleshooting: `30%`
- Services & Networking: `20%`
- Workloads & Scheduling: `15%`
- Storage: `10%`

See [`docs/steering/exam-blueprints/cka.md`](docs/steering/exam-blueprints/cka.md) for the working blueprint used in this repository.

## Killercoda Notes

The repository assumes Killercoda-compatible scenarios with:

- `scenario.json`
- markdown instructions for intro, finish, and steps
- optional `verify.sh`, foreground, and background scripts
- optional `structure.json` files for course ordering

Use smaller environments when possible. For CKA tasks, default to:

- `kubernetes-kubeadm-1node` for single-node administration tasks
- `kubernetes-kubeadm-2nodes` when scheduling, node operations, or networking between nodes matters

## Authoring Workflow

1. Pick an exam and domain.
2. Break the domain into one or more hands-on objectives.
3. Use [`docs/steering/ai-scenario-generation.md`](docs/steering/ai-scenario-generation.md) and [`AGENTS.md`](AGENTS.md) to steer AI generation.
4. Create or extend a scenario from [`templates/killercoda`](templates/killercoda).
5. Add the scenario under the appropriate course path.
6. Validate that the scenario is exam-realistic, time-bounded, and compatible with current Killercoda image constraints.

## Initial Content

- CKA authoring guidance
- standard OSS project docs
- Killercoda scenario template
- initial `CKA` course structure
- sample CKA scenario: RBAC troubleshooting

## Contributing

See [`CONTRIBUTING.md`](CONTRIBUTING.md).

## Security

See [`SECURITY.md`](SECURITY.md). Never place production credentials or sensitive data in scenarios.
