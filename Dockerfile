# syntax=docker/dockerfile:1.7
FROM python:3.12-slim AS builder
WORKDIR /build
RUN --mount=type=secret,id=ga2-c616f4a7 \
    sh -c 'test ! -f /run/secrets/ga2-c616f4a7 || sha256sum /run/secrets/ga2-c616f4a7 > /tmp/ga2-secret.hash'

FROM python:3.12-slim AS runtime
ENV PYTHONDONTWRITEBYTECODE=1
WORKDIR /app
RUN useradd --uid 1000 --create-home appuser
COPY app/ /app/
USER 1000:1000
EXPOSE 8000
CMD ["python", "-m", "http.server", "8000"]
