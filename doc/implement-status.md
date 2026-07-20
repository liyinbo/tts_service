# TTS Service Implementation Status

Date: 2026-07-20

## Current Status

The repository has been created for the application/chart side of the `gpu_ops` migration. Packaging and tests are being prepared; no production ownership has moved yet.

## Completed

- Defined repository and cluster ownership boundaries.
- Defined immutable release, safe-route gateway, privacy, and compatibility requirements.
- Added the initial Helm chart and web-image packaging structure.
- `scripts/check.sh`: pass with Helm lint and both default and existing-claim renders.
- Local non-root web image build and startup: pass.
- Safe-route check: `/v1/completions` returns HTTP 404 from the web gateway.
- The `v0.1.0` and `v0.1.1` workflows were rejected during YAML compilation before job creation; no artifacts were published for those tags. The corrected workflow is included in `v0.1.2`.

## Open Items

- Validate packaging and publish the first release artifacts.
- Pin the release from `gpu_ops` and complete its runtime acceptance gates.
