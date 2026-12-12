#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
for i in $(seq 1 90); do
  if curl --fail --silent --max-time 3 http://127.0.0.1:8787/v1/capsules/42 > /tmp/qevane-compose-smoke.json; then break; fi
  sleep 1
done
python3 - <<'PY'
import json
with open("/tmp/qevane-compose-smoke.json") as f: j=json.load(f)
assert j["verification"]["integrityValid"] is True
assert j["verification"]["chainAuthenticated"] is False
assert j["capsule"]["payload"]["block"]["number"]==42
print("Synthetic capsule endpoint passed")
PY
rm -f /tmp/qevane-compose-smoke.json
curl --fail --silent http://127.0.0.1:8787/metrics | grep qevane_http_requests_total
for i in $(seq 1 30); do
  if docker compose exec -T worker node -e "const s=require('/data/checkpoint.json');if(s.next<43)process.exit(1)" 2>/dev/null; then echo "Worker checkpoint passed"; exit 0; fi
  sleep 2
done
echo "Worker checkpoint unavailable" >&2
exit 1
