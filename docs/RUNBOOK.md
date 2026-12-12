# Local operations

1. Run prepare.py to fetch pinned sources.
2. Copy .env.example, use a local development write token.
3. Start Compose and run smoke.sh. Inspect logs and /metrics.
4. Stop using docker compose down. Volumes are retained.
5. Back up data before any destructive reset. Never remove volumes to recover a live reorg.

The fixture is deterministic and synthetic. The local checkpoint halts on hash divergence. This Compose file does not automatically configure any real blockchain RPC or public hosting. Production environments must use reviewed network-specific settings and secret injection, durable storage, access controls and monitored backups.
