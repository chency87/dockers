# dockers

Docker images shared by several projects. Each folder holds one image.

| Image | Contents |
|---|---|
| `devcontainer-base` | Debian 13 with Python 3.12 and uv, Rust, Node.js 24 with pnpm, clang, Chromium, ffmpeg, Graphviz, eSpeak NG and CodeGraph. Runs as `user` (UID 1000). |

## Use an image

In a project's `docker-compose.yml`:

```yaml
services:
  dev:
    image: ghcr.io/chency87/devcontainer-base:2026-12
```

To add tools for one project, build on top of it:

```dockerfile
FROM ghcr.io/chency87/devcontainer-base:2026-12
USER root
RUN apt-get update && apt-get install --no-install-recommends --yes postgresql-client
USER user
```

## Release a new version

Push a tag named `<folder>/<version>`. GitHub Actions builds the image for amd64 and
arm64, runs the folder's `smoke-test.sh`, and publishes it if both pass.

```sh
git tag devcontainer-base/2027-01
git push origin devcontainer-base/2027-01
```

Use a new version each time, so projects move to it when they choose.

## Build locally

```sh
docker build -t devcontainer-base devcontainer-base
docker run --rm -i devcontainer-base bash -l < devcontainer-base/smoke-test.sh
```
