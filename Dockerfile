# PostgreSQL image of Database services: CloudNativePG's standard image plus the extensions it lacks.
# The PGDG apt repository is already configured in the base image.
FROM ghcr.io/cloudnative-pg/postgresql:18.7-standard-trixie

USER 0
# hadolint ignore=DL3008
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        postgresql-18-postgis-3 \
        postgresql-18-cron \
        postgresql-18-partman \
        postgresql-18-hypopg \
    && rm -rf /var/lib/apt/lists/*
USER 26

LABEL org.opencontainers.image.source="https://github.com/epilayer-public/epilayer-postgres" \
      org.opencontainers.image.description="CloudNativePG PostgreSQL image with PostGIS, pg_cron, pg_partman and hypopg"

