# Autotouch AI CLI — Official Docker Image

[Autotouch](https://www.autotouch.ai) is the AI-first sales engagement platform for growing sales teams. AI agents research accounts, find verified emails and mobiles, build sequences and queue parallel-dialer calls. Reps approve every email and message before it goes out, and have the conversations.

This repository builds the official multi-architecture (`linux/amd64`, `linux/arm64`) container image for [`autotouch-cli`](https://pypi.org/project/autotouch-cli/), giving scripts, CI/CD pipelines, and AI agents command-driven access to the Autotouch Smart Table developer API without managing a local Python environment.

Published to both **Docker Hub** (`nicoloat/autotouch-cli`) and **GitHub Container Registry** (`ghcr.io/autotouch-ai/autotouch-cli`).

## Quick Start

Show available commands:

```bash
docker run --rm nicoloat/autotouch-cli --help
# Or via GitHub Container Registry:
docker run --rm ghcr.io/autotouch-ai/autotouch-cli --help
```

Check the installed CLI version:

```bash
docker run --rm ghcr.io/autotouch-ai/autotouch-cli --version
```

## Authenticate with a Developer API Key

Generate a scoped Developer API Key (`stk_...`) in Autotouch Settings (see the [API Quickstart](https://www.autotouch.ai/docs/api/quickstart)) and pass it via `AUTOTOUCH_API_KEY`:

```bash
# Verify authentication
docker run --rm \
  -e AUTOTOUCH_API_KEY="$AUTOTOUCH_API_KEY" \
  ghcr.io/autotouch-ai/autotouch-cli auth check --output json

# Inspect workspace capabilities
docker run --rm \
  -e AUTOTOUCH_API_KEY="$AUTOTOUCH_API_KEY" \
  ghcr.io/autotouch-ai/autotouch-cli capabilities --output json

# List Smart Tables
docker run --rm \
  -e AUTOTOUCH_API_KEY="$AUTOTOUCH_API_KEY" \
  ghcr.io/autotouch-ai/autotouch-cli tables list --output json
```

### Environment Variables

| Variable | Description | Default |
| --- | --- | --- |
| `AUTOTOUCH_API_KEY` | Scoped Developer API Key (`stk_...`) | — |
| `AUTOTOUCH_API_URL` | Base API origin URL | `https://app.autotouch.ai` |
| `AUTOTOUCH_CONFIG_PATH` | Optional path to a persisted CLI config file | `/home/autotouch/.config/autotouch/config.json` |

### Persisting Local Config (Optional)

If you use `autotouch setup` or `autotouch auth set-key` across container runs, mount a host directory for the CLI config:

```bash
docker run --rm \
  -v "$HOME/.config/autotouch:/home/autotouch/.config/autotouch" \
  ghcr.io/autotouch-ai/autotouch-cli auth show
```

## CI/CD Usage Example

Run Autotouch workflows directly inside GitHub Actions or any container-based CI runner:

```yaml
jobs:
  sync-table:
    runs-on: ubuntu-latest
    steps:
      - name: Check Autotouch API authentication
        env:
          AUTOTOUCH_API_KEY: ${{ secrets.AUTOTOUCH_API_KEY }}
        run: |
          docker run --rm \
            -e AUTOTOUCH_API_KEY \
            ghcr.io/autotouch-ai/autotouch-cli auth check --output json
```

## Building Locally

Override `AUTOTOUCH_CLI_VERSION` to build against a specific [`autotouch-cli`](https://pypi.org/project/autotouch-cli/) release:

```bash
docker build \
  --build-arg AUTOTOUCH_CLI_VERSION=0.2.137 \
  -t autotouch-cli:local .
```

The container runs as the unprivileged `autotouch` user (UID `10001`) on `python:3.12-slim` with `ENTRYPOINT ["autotouch"]`.

## Image Tags

- `latest` — latest release built from `main`
- `vX.Y.Z` / `X.Y.Z` — pinned release tags matching `autotouch-cli` versions

## Links & Documentation

- [Autotouch AI](https://www.autotouch.ai) — AI-first sales engagement platform
- [CLI Documentation](https://www.autotouch.ai/docs/api/cli) — full command reference and agent workflows
- [API Quickstart](https://www.autotouch.ai/docs/api/quickstart) — developer API keys, scopes, and endpoints
- [Integrations](https://www.autotouch.ai/integrations) — Attio, HubSpot, Salesforce, MCP, and developer tools
- [autotouch-cli on PyPI](https://pypi.org/project/autotouch-cli/) — Python package distribution

## License

[MIT](LICENSE)
