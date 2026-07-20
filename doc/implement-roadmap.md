# TTS Service Implementation Roadmap

## Phase 1: Repository Foundation

- [x] Establish repository ownership and control documents.
- [x] Import the existing browser UI without functional changes.
- [x] Define stable application and cluster integration contracts.

## Phase 2: Packaging

- [x] Build the UI and safe-route gateway as a versioned nginx image.
- [x] Add a reusable Helm chart for API, web, Services, and optional cache PVC.
- [x] Expose runtime, resources, scheduling, persistence, and image settings as values.
- [x] Keep cluster-specific Ingress and Certificate resources outside the chart.

## Phase 3: Verification and Release

- [x] Pass static, chart render, route-safety, and container checks.
- [x] Publish the first immutable web image and OCI chart.
- [x] Record published versions and digests in status.

## Phase 4: Cluster Migration

- [x] Validate the chart using the `gpu_ops` production values.
- [x] Complete the single-owner Helm cutover and acceptance tests in `gpu_ops`.
- [ ] Confirm rollback and post-cutover soak evidence.
