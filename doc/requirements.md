# TTS Service Requirements

## Scope

Package the Qwen3 TTS service as immutable container artifacts and a reusable OCI Helm chart. The first runtime is `vllm/vllm-omni:v0.22.0` serving `Qwen/Qwen3-TTS-12Hz-1.7B-Base`.

## Requirements

### REQ-SVC-001 API

The service must provide health, model, voice-list, realtime streaming synthesis, and reference-audio voice clone behavior required by the `gpu_ops` TTS contract.

### REQ-SVC-002 Safe External Surface

The web gateway must proxy only `/health`, `/v1/models`, `/v1/audio/voices`, and `/v1/audio/speech` to the model API. Other `/v1` routes must not reach vLLM-Omni.

### REQ-SVC-003 Web UI

The versioned web image must provide synthesis, streaming playback, reference audio, reference transcript, model/task/language/voice selection, request state, errors, and latency visibility.

### REQ-SVC-004 Helm Chart

The chart must own portable Deployments, Services, probes, application configuration, scheduling inputs, and optional cache-claim creation. It must support an existing PVC and default Ingress and Certificate creation to disabled.

### REQ-SVC-005 Immutable Releases

CI must publish versioned web images and versioned OCI charts traceable to a Git revision. Consumers must be able to pin image digests and chart versions without using `latest`.

Release images must include build provenance and an SBOM. The chart must be consumed by OCI digest; signature enforcement is deferred until the deployment platform manages verification keys.

### REQ-SVC-006 Privacy

Model weights, private voice samples, embeddings, credentials, generated private audio, and kubeconfigs must not be committed or embedded in published artifacts.

### REQ-SVC-007 Compatibility

Defaults must preserve the `qwen3-tts-api` and `tts-web` service names, port 80 service contract, API port 8091, `/models` cache mount, health path, one-GPU request, and `Recreate` API rollout used by `gpu_ops`.
