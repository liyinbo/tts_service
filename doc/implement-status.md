# TTS Service Implementation Status

Date: 2026-07-20

## Current Status

The repository has published its first validated immutable release for the application/chart side of the `gpu_ops` migration. No production ownership has moved yet.

## Completed

- Defined repository and cluster ownership boundaries.
- Defined immutable release, safe-route gateway, privacy, and compatibility requirements.
- Added the initial Helm chart and web-image packaging structure.
- `scripts/check.sh`: pass with Helm lint and both default and existing-claim renders.
- Local non-root web image build and startup: pass.
- Safe-route check: `/v1/completions` returns HTTP 404 from the web gateway.
- The `v0.1.0` and `v0.1.1` workflows were rejected during YAML compilation before job creation; no artifacts were published for those tags. The corrected workflow is included in `v0.1.2`.
- GitHub Actions run `29719826492`: pass for validation, multi-architecture image publication, and OCI chart publication.
- Web image: `ghcr.io/liyinbo/tts-service-web:v0.1.2`, index digest `sha256:f424413b2c685188b879c3de6c14a79da9227ecb963e52651306cc7a86a3e252`.
- OCI chart: `oci://ghcr.io/liyinbo/charts/tts-service`, version `0.1.2`, digest `sha256:c74038372e1c8b9a206852fe5b1845b160b7fb92270693bc7eb0a72ff76da5d9`.

## Migration Evidence

- Production cutover from legacy Kustomize workloads to Helm: pass using a suspended single-owner handoff.
- `gpu_ops` runtime acceptance suite on chart `0.1.2`: pass.
- Forward upgrade to `0.1.3`, GitOps rollback to `0.1.2`, and return to `0.1.3`: pass without changing the existing PVC identity.
- GitHub Actions run `29721344193`: pass for static/chart checks, mock-backed gateway API/route checks, high/critical vulnerability scan, and kind-backed Helm install/upgrade checks.
- Final `gpu_ops` chart `0.1.3` reconciliation and five-minute soak: pass with 10/10 readiness/HTTPS samples, zero workload restarts, stable approximately 16GiB GPU memory, warm first chunk at 113.81ms, and total synthesis at 520.36ms.
