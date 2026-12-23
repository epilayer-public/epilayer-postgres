# epilayer-postgres

The PostgreSQL image of EpiLayer's managed PostgreSQL (Database services). It is
[CloudNativePG](https://cloudnative-pg.io)'s `standard` image plus extensions from the
[PGDG](https://wiki.postgresql.org/wiki/Apt) packages, and nothing else: no patched PostgreSQL and no own
CloudNativePG plugin. A cluster that leaves EpiLayer keeps running on it unchanged.

| Extension | 18 | Created by |
|---|---|---|
| PostGIS (`postgis`) | 3.7.0 | the platform, when the service asks for it |
| hypopg | 1.4.6 | the platform, when the service asks for it |
| pg_partman | 5.5.1 | the database owner, `CREATE EXTENSION` (needs no superuser) |
| pg_cron | 1.6.8 | not offered yet: it needs preloading |

Everything in the base image (`vector`, `pgaudit`, contrib) is unchanged.

```
ghcr.io/epilayer-public/epilayer-postgres:18.7.0
```

## Releases

A release `v<major>.<minor>.<build>`, e.g. `v18.7.0` (PostgreSQL 18.7, first build), publishes
`<major>.<minor>.<build>` and `<major>.<minor>`. A new PostgreSQL minor raises the base image in the `Dockerfile` and
the minor; a rebuild of the same minor (new extension versions) raises the build. Each major has its own `Dockerfile`
once there is more than one.

## Check locally

```sh
docker build -t epilayer-postgres .
docker run --rm --entrypoint bash epilayer-postgres -c 'export PATH=/usr/lib/postgresql/18/bin:$PATH
  initdb -D /tmp/d -U postgres >/dev/null && pg_ctl -D /tmp/d -o "-k /tmp" -l /tmp/l start >/dev/null &&
  psql -h /tmp -U postgres -c "create extension postgis" -c "create extension hypopg" \
    -c "create extension pg_partman" -c "select extname, extversion from pg_extension"'
```

## License

The code in this repository is under the Mozilla Public License 2.0 ([LICENSE.txt](LICENSE.txt)). The image contains
PostgreSQL, CloudNativePG's image and the PGDG packages under their own licenses.
