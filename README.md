# Qevane Infrastructure

Reproducible local deployment of the Qevane API, continuous worker, Go archive and Prometheus monitoring using commit-pinned source checkouts.

Part of [Qevane Engineering](https://github.com/tryqevanedevs), targeting [@Enter_Elysium](https://x.com/Enter_Elysium).

## Local synthetic environment

Requires Docker Compose v2, Git, Python 3 and Bash.

```sh
python3 scripts/prepare.py
cp .env.example .env
docker compose up --build -d
bash scripts/smoke.sh
docker compose logs worker
docker compose down
```

API: http://127.0.0.1:8787. Prometheus: http://127.0.0.1:9090. The archive and RPC fixture are internal. Persistent named volumes retain archive data and checkpoint state. To reset synthetic data, explicitly run `docker compose down -v`.

## Deployment boundaries

Defaults use the synthetic RPC fixture and chain ID 1, not an actual Elysium endpoint. The API and metrics bind to loopback. The example write token is development-only. Do not expose this stack publicly. Live RPC validation, TLS, secrets management, backups, quotas, recovery and infrastructure security review are prerequisites for a production deployment. Images use version tags, not immutable digests.

[Runbook](docs/RUNBOOK.md) · [Security](SECURITY.md)
