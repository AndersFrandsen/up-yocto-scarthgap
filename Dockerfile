# Yocto build host
# https://docs.yoctoproject.org/ref-manual/system-requirements.html

FROM debian:13

ARG DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
        build-essential \
        chrpath \
        cpio \
        debianutils \
        diffstat \
        file \
        gawk \
        gcc \
        git \
        iputils-ping \
        libacl1 \
        locales \
        lz4 \
        python3 \
        python3-git \
        python3-jinja2 \
        python3-pexpect \
        python3-pip \
        python3-subunit \
        socat \
        texinfo \
        unzip \
        wget \
        xz-utils \
        zstd \
        ca-certificates \
        curl \
        neovim \
        && rm -rf /var/lib/apt/lists/*

# BitBake requires a UTF-8 locale (en_US.UTF-8 per the manual).
RUN sed -i 's/^# *\(en_US.UTF-8 UTF-8\)/\1/' /etc/locale.gen && locale-gen
ENV LANG=en_US.UTF-8 \
    LC_ALL=en_US.UTF-8

# BitBake refuses to run as root, so build as an unprivileged user.
# Match your host UID/GID so bind-mounted files keep sane ownership:
#   docker build --build-arg UID=$(id -u) --build-arg GID=$(id -g) ...
ARG UID=1000
ARG GID=1000
RUN groupadd --gid ${GID} builder \
    && useradd --uid ${UID} --gid ${GID} --create-home --shell /bin/bash builder

USER builder
WORKDIR /work
CMD ["/bin/bash"]
