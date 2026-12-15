---
name: Autotouch AI CLI
description: Query companies, create or update B2B leads, and verify API credentials with the Autotouch AI REST API from Woodpecker CI pipelines.
author: Autotouch AI
tags: [api, crm, sales, cli, automation]
containerImage: nicoloat/autotouch-cli
containerImageUrl: https://hub.docker.com/r/nicoloat/autotouch-cli
url: https://github.com/Autotouch-AI/autotouch-docker
---

Run the official [Autotouch AI](https://www.autotouch.ai) CLI (`autotouch-cli`) inside Woodpecker CI pipelines to sync leads, query company records, or verify API credentials as part of CI/CD or scheduled automation workflows.

## Example

```yaml
steps:
  - name: verify-autotouch-auth
    image: nicoloat/autotouch-cli:latest
    environment:
      AUTOTOUCH_API_KEY:
        from_secret: autotouch_api_key
    commands:
      - autotouch auth check
```

### Syncing or querying leads in a pipeline step

```yaml
steps:
  - name: list-autotouch-leads
    image: nicoloat/autotouch-cli:latest
    environment:
      AUTOTOUCH_API_KEY:
        from_secret: autotouch_api_key
    commands:
      - autotouch leads list --limit 10
```

## Environment variables

- `AUTOTOUCH_API_KEY` (required): Your Autotouch AI API key (`at_live_...`), stored as a Woodpecker secret.
- `AUTOTOUCH_API_URL` (optional): Override the API base URL (defaults to `https://app.autotouch.ai/api`).

## Documentation

- [Autotouch AI Homepage](https://www.autotouch.ai)
- [Autotouch CLI Documentation](https://www.autotouch.ai/docs/api/cli)
- [Container Source Repository](https://github.com/Autotouch-AI/autotouch-docker)
