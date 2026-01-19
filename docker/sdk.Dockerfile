# x86_64 Linux 開発環境
FROM ubuntu:24.04

ENV TZ=Asia/Tokyo

# Installing debian packages
RUN apt-get update -qq \
  && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
    autoconf \
    automake \
    build-essential \
    ca-certificates \
    curl \
    gcc \
    g++-14 \
    git \
    gpg \
    iproute2 \
    iputils-ping \
    jq \
    less \
    libboost-all-dev \
    libbz2-dev \
    libcgroup-dev \
    libtar-dev \
    libtool \
    libxml2-utils \
    lsb-release \
    python3 \
    python3-pip \
    sudo \
    tzdata \
    unzip \
    vim \
    xz-utils \
    googletest \
    libgtest-dev \
    libgmock-dev \
  && curl https://apt.kitware.com/keys/kitware-archive-latest.asc | gpg --dearmor > /usr/share/keyrings/kitware-archive-keyring.gpg \
  && echo "deb [signed-by=/usr/share/keyrings/kitware-archive-keyring.gpg] https://apt.kitware.com/ubuntu/ $(lsb_release -cs) main" > /etc/apt/sources.list.d/kitware.list \
  && apt-get update -qq \
  && DEBIAN_FRONTEND=noninteractive apt-get install -y \
    cmake=3.31.6-0kitware1ubuntu24.04.1 \
    cmake-data=3.31.6-0kitware1ubuntu24.04.1 \
    make \
    pkg-config \
  && rm -rf /var/lib/apt/lists/*

# Installing Python packages
RUN printf "[global]\nbreak-system-packages = true\n" > /etc/pip.conf \
  && pip3 install --no-cache-dir \
    grpcio-tools

# Setting up no passwd sudoers
RUN echo "Defaults:ALL env_keep += \"HTTP_PROXY HTTPS_PROXY http_proxy https_proxy no_proxy\"" \
  > /etc/sudoers.d/sudo_no_passwd \
  && echo "ALL ALL=(ALL:ALL) NOPASSWD: ALL" >> /etc/sudoers.d/sudo_no_passwd

# Setting up entrypoint of the container
COPY --chmod=755 docker/entrypoint.sh /entrypoint.sh
ENTRYPOINT ["/entrypoint.sh"]
CMD ["/bin/bash", "-li"]

SHELL ["bash", "-c"]
