ARG BASE_IMAGE=nousresearch/hermes-agent:v1.1.1
FROM ${BASE_IMAGE}

LABEL org.opencontainers.image.source="https://github.com/patricklecuyer/hermes-agent"
LABEL org.opencontainers.image.description="Hermes Agent v1.1.1 + Buzz persisted thread participation fix"

USER root
COPY --chmod=a+rX,go-w adapter.py /opt/hermes/plugins/platforms/buzz/adapter.py
COPY --chmod=a+rX,go-w plugin.yaml /opt/hermes/plugins/platforms/buzz/plugin.yaml
