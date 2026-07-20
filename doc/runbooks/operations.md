# Release Operations

## Normal Upgrade

1. Update and test application/chart changes on `main`.
2. Bump chart `version`, `appVersion`, and the default web image tag to the same semantic version.
3. Tag `v<version>` and wait for validation, gateway integration, vulnerability scan, multi-architecture image publication, SBOM/provenance generation, and OCI chart publication.
4. Record the image and chart digests in `doc/implement-status.md`.
5. Update the pinned digests in `gpu_ops` through a reviewed commit and run its acceptance tests.

Tags and artifacts are immutable. Failed tags are not moved or reused.

## Compatibility

Chart changes must preserve service names, selectors, ports, probes, `/models`, and `existingClaim` behavior unless `gpu_ops` is updated in a coordinated migration. Breaking changes require a major chart version.

## CVE Response

Dependabot proposes Docker base-image and GitHub Actions updates. CI blocks known high or critical source/configuration findings. For a runtime-image CVE, rebuild and publish a new patch release, update the pinned digest in `gpu_ops`, validate, and retain the preceding clean release for rollback.

## Artifact Unavailability

Do not switch to `latest` or an unpinned mirror. Keep the currently running digest while investigating registry availability. If the selected release is unavailable to new nodes, roll back GitOps to a retained digest already validated by `gpu_ops`; mirror artifacts only through a documented, digest-verified release.

## Provenance Policy

Release images carry OCI revision labels, BuildKit provenance, and SBOM attestations. OCI charts are pinned and verified operationally by registry digest and Git tag; chart signature enforcement is deferred until Flux verification keys are managed by the platform.
