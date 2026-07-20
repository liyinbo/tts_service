#!/usr/bin/env sh
set -eu

test -s web/index.html
test -s web/app.js
test -s web/styles.css
test -s web/nginx.conf
test -s charts/tts-service/Chart.yaml
test -s charts/tts-service/values.yaml

grep -q 'location = /v1/audio/speech' web/nginx.conf
grep -q 'location ^~ /v1/' web/nginx.conf
grep -q 'return 404' web/nginx.conf
grep -q 'enabled: false' charts/tts-service/values.yaml
grep -q 'existingClaim' charts/tts-service/values.yaml
grep -q 'nvidia.com/gpu' charts/tts-service/values.yaml

if command -v helm >/dev/null 2>&1; then
  helm lint charts/tts-service
  helm template tts-service charts/tts-service --namespace tts >/tmp/tts-service-default.yaml
  helm template tts-service charts/tts-service --namespace tts --set persistence.existingClaim=qwen3-tts-model-cache >/tmp/tts-service-existing-claim.yaml
  grep -q 'kind: PersistentVolumeClaim' /tmp/tts-service-default.yaml
  if grep -q 'kind: PersistentVolumeClaim' /tmp/tts-service-existing-claim.yaml; then
    echo 'existingClaim render unexpectedly contains a PVC' >&2
    exit 1
  fi
else
  echo 'helm is required for full chart validation' >&2
  exit 1
fi

echo 'tts_service checks passed'
