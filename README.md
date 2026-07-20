# TTS Service

Qwen3 TTS application packaging, web UI, container image, and reusable Helm chart.

The chart deploys the model API and a web gateway that exposes only the supported TTS routes. Production cluster configuration is maintained separately in `gpu_ops`.

```bash
scripts/check.sh
```

See `doc/requirements.md` and `doc/implement-roadmap.md` for the release and migration contracts.
