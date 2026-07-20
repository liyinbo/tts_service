# TTS Service Test Cases

## TC-SVC-001 Static Gate

Run `scripts/check.sh`.

Expected: shell syntax, chart structure, templates, required defaults, web assets, and safe nginx route policy pass.

CI also runs the mock-backed web gateway integration and a high/critical vulnerability gate.

## TC-SVC-010 Chart Default Render

Render the chart with defaults.

Expected: API and web workloads and Services render; no Ingress or Certificate renders; the cache PVC renders only when no existing claim is selected.

## TC-SVC-020 Existing Claim Render

Render with `persistence.existingClaim=qwen3-tts-model-cache`.

Expected: the API mounts that claim and the chart does not render a PVC.

## TC-SVC-030 Safe Route Boundary

Inspect and exercise the web gateway configuration.

Expected: supported TTS paths proxy to the API and inherited `/v1` generation paths return 404 without reaching it.

## TC-SVC-040 Immutable Release

Inspect published image and OCI chart metadata.

Expected: artifacts use a semantic release version, are traceable to a Git SHA, and can be consumed without `latest`.
