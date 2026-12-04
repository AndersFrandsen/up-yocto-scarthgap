# Yocto (scarthgap) build environment

Builds a Yocto/Poky `scarthgap` image inside a Debian 13 Docker container, so the host distribution does not matter. The repo root is mounted at `/work` in the container; downloads and sstate caches live outside the repo in `~/.cache/yocto` on the Docker host.

## Prerequisites

- [Docker](https://docs.docker.com/engine/install/)
- [just](https://github.com/casey/just)

## Getting started

```sh
# 1. Clone with the layers (poky is a git submodule, pinned to an exact commit)
git clone --recurse-submodules https://github.com/AndersFrandsen/up-yocto-scarthgap.git
cd yocto

# 2. Build the builder image (once)
just build-image

# 3. Open a shell in the container
just shell

# 4. Inside the container: build the yocto image
cd /work
source poky/oe-init-build-env build-qemu
bitbake core-image-minimal

# 5. Boot it in QEMU (from the host; exit with Ctrl-A X)
just qemu
```

## Layout

| Path | Purpose |
| --- | --- |
| `poky/` | Poky `scarthgap` (git submodule) |
| `meta-custom/` | Project layer; its `conf/templates/default` generates `local.conf` and `bblayers.conf` for new build directories (selected via `TEMPLATECONF` in `just shell`) |
| `Dockerfile` | Builder image definition |
| `justfile` | `build-image`, `shell`, `qemu` |
