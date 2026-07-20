#!/usr/bin/env sh
set -eu

network=tts-service-check
api_container=tts-service-check-api
web_container=tts-service-check-web

cleanup() {
  docker stop "${web_container}" "${api_container}" >/dev/null 2>&1 || true
  docker network rm "${network}" >/dev/null 2>&1 || true
}
trap cleanup EXIT

cleanup
docker network create "${network}" >/dev/null
docker build -t tts-service-web:check web >/dev/null
docker run --rm -d --name "${api_container}" --network "${network}" --network-alias qwen3-tts-api \
  -v "$PWD/tests/mock_api.py:/mock_api.py:ro" python:3.12-alpine python /mock_api.py >/dev/null
docker run --rm -d --name "${web_container}" --network "${network}" -p 18082:8080 tts-service-web:check >/dev/null

curl --retry 15 --retry-connrefused --retry-delay 1 -fsS http://127.0.0.1:18082/ | grep -q 'Realtime speech studio'
curl --retry 15 --retry-all-errors --retry-delay 1 -fsS http://127.0.0.1:18082/health | grep -q 'ok'
curl -fsS http://127.0.0.1:18082/v1/models | grep -q 'mock-tts'
curl -fsS http://127.0.0.1:18082/v1/audio/voices | grep -q 'voices'
test "$(curl -sS -o /dev/null -w '%{http_code}' -X POST http://127.0.0.1:18082/v1/audio/speech)" = 200
test "$(curl -sS -o /dev/null -w '%{http_code}' -X POST http://127.0.0.1:18082/v1/completions)" = 404

echo 'tts web gateway checks passed'
