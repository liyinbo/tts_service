# TTS Service

## Scope

This repository owns the TTS application boundary, web UI, container build definitions, reusable Helm chart, application contract tests, and release automation.

Cluster-specific Flux resources, production values, GPU-node policy, persistent-volume selection, Certificate, Ingress, DNS, and live operations remain in `gpu_ops`.

## Documentation

Keep project documentation under `doc/`, except this file and `README.md`. Maintain these control documents with implementation changes:

- `doc/requirements.md`
- `doc/implement-roadmap.md`
- `doc/implement-status.md`
- `doc/test-cases.md`

Runbooks belong under `doc/runbooks/`.

## Safety

- Never commit model weights, private voice samples, embeddings, generated private audio, credentials, or kubeconfigs.
- Publish immutable image versions and Helm chart versions; never deploy a floating `latest` tag.
- Keep Ingress and Certificate disabled by default in the reusable chart.
- Preserve the stable service names, ports, probe paths, and model-cache mount contract used by `gpu_ops` unless a coordinated compatibility change is documented.
