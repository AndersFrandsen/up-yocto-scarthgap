image   := "yocto-builder:debian13"
cache   := env('HOME') / ".cache/yocto"

# Clean (no cache) build of the Yocto builder image
build-image:
    docker build --no-cache \
        --build-arg UID=$(id -u) \
        --build-arg GID=$(id -g) \
        -t {{image}} .

# Interactive shell in the builder container.
# template: under meta-custom/conf/templates/ (default: default)
shell template="default":
    mkdir -p {{cache}}/downloads {{cache}}/sstate-cache
    docker run --rm -it \
        -v "{{justfile_directory()}}":/work \
        -v {{cache}}/downloads:/cache/downloads \
        -v {{cache}}/sstate-cache:/cache/sstate-cache \
        -e TEMPLATECONF=/work/meta-custom/conf/templates/{{template}} \
        {{image}}

# Boot the qemux86-64 image in QEMU
# Exit QEMU with Ctrl-A X.
qemu:
    docker run --rm -it \
        -v "{{justfile_directory()}}":/work \
        -v {{cache}}/downloads:/cache/downloads \
        -v {{cache}}/sstate-cache:/cache/sstate-cache \
        {{image}} \
        bash -c 'cd /work && source poky/oe-init-build-env build-qemu >/dev/null && runqemu qemux86-64 nographic slirp'
