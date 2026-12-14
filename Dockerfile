FROM python:3.12-slim

ARG AUTOTOUCH_CLI_VERSION=0.2.137

LABEL org.opencontainers.image.title="Autotouch AI CLI" \
      org.opencontainers.image.description="Official container image for the Autotouch AI CLI (autotouch-cli) for AI-first sales engagement." \
      org.opencontainers.image.url="https://www.autotouch.ai" \
      org.opencontainers.image.documentation="https://www.autotouch.ai/docs/api/cli" \
      org.opencontainers.image.source="https://github.com/Autotouch-AI/autotouch-docker" \
      org.opencontainers.image.vendor="Autotouch AI" \
      org.opencontainers.image.licenses="MIT" \
      org.opencontainers.image.version="${AUTOTOUCH_CLI_VERSION}"

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1

RUN pip install --no-cache-dir "autotouch-cli==${AUTOTOUCH_CLI_VERSION}" \
    && groupadd --gid 10001 autotouch \
    && useradd --uid 10001 --gid 10001 --create-home --shell /sbin/nologin autotouch

USER autotouch
WORKDIR /home/autotouch

ENTRYPOINT ["autotouch"]
CMD ["--help"]
