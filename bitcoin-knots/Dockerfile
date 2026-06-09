FROM debian:bookworm-slim AS builder

ARG KNOTS_TAG=v29.3.knots20260508
ARG KNOTS_REPO=https://github.com/bitcoinknots/bitcoin.git
ARG KNOTS_SIGNING_KEY=1A3E761F19D2CC7785C5502EA291A2C45D0C504A

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
    ca-certificates \
    git \
    gnupg \
    build-essential \
    cmake \
    pkgconf \
    python3 \
    libevent-dev \
    libboost-dev \
    libsqlite3-dev \
    libzmq3-dev \
    && rm -rf /var/lib/apt/lists/*

RUN gpg --keyserver hkps://keys.openpgp.org --recv-keys "${KNOTS_SIGNING_KEY}" \
    && gpg --fingerprint "${KNOTS_SIGNING_KEY}"

RUN git clone "${KNOTS_REPO}" /src/bitcoin \
    && cd /src/bitcoin \
    && git checkout "${KNOTS_TAG}" \
    && git verify-tag "${KNOTS_TAG}"

WORKDIR /src/bitcoin

RUN cmake -B build \
    -DBUILD_GUI=OFF \
    -DBUILD_TESTS=OFF \
    -DBUILD_BENCH=OFF \
    -DWITH_ZMQ=ON \
    -DBUILD_WALLET=ON \
    -DRDTS_CONSENT=RUNTIME_CHECK \
    && cmake --build build -j"$(nproc)"

FROM debian:bookworm-slim AS runtime

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
    ca-certificates \
    libatomic1 \
    libevent-2.1-7 \
    libevent-extra-2.1-7 \
    libevent-pthreads-2.1-7 \
    libminiupnpc17 \
    libnatpmp1 \
    libsqlite3-0 \
    libzmq5 \
    less \
    && rm -rf /var/lib/apt/lists/*

COPY --from=builder /src/bitcoin/build/bin/bitcoind /usr/local/bin/bitcoind
COPY --from=builder /src/bitcoin/build/bin/bitcoin-cli /usr/local/bin/bitcoin-cli

COPY docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh
RUN chmod +x /usr/local/bin/docker-entrypoint.sh

ENTRYPOINT ["docker-entrypoint.sh"]
CMD ["bitcoind", "-printtoconsole"]

# FROM debian:bookworm-slim

# ARG KNOTS_VERSION=29.3.knots20260210+bip110-v0.4.1
# ARG KNOTS_ARCHIVE=bitcoin-${KNOTS_VERSION}-aarch64-linux-gnu.tar.gz
# ARG KNOTS_SHA256=6ec0c35f57e761e8434e62af1ac3eb1330e5a7c669c092d90c368c24e207c62d
# ARG KNOTS_URL=https://github.com/dathonohm/bitcoin/releases/download/v29.3.knots20260210%2Bbip110-v0.4.1/${KNOTS_ARCHIVE}
# RUN apt-get update \
#     && apt-get install -y --no-install-recommends \
#         ca-certificates \
#         curl \
#         tar \
#     && rm -rf /var/lib/apt/lists/*

# RUN curl -L "${KNOTS_URL}" -o "/tmp/${KNOTS_ARCHIVE}" \
#     && echo "${KNOTS_SHA256}  /tmp/${KNOTS_ARCHIVE}" | sha256sum -c - \
#     && tar -xzf "/tmp/${KNOTS_ARCHIVE}" -C /tmp \
#     && install -m 0755 /tmp/bitcoin-${KNOTS_VERSION}/bin/bitcoind /usr/local/bin/bitcoind \
#     && install -m 0755 /tmp/bitcoin-${KNOTS_VERSION}/bin/bitcoin-cli /usr/local/bin/bitcoin-cli \
#     && rm -rf "/tmp/${KNOTS_ARCHIVE}" "/tmp/bitcoin-${KNOTS_VERSION}"

# COPY docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh
# RUN chmod +x /usr/local/bin/docker-entrypoint.sh

# ENTRYPOINT ["docker-entrypoint.sh"]
# CMD ["bitcoind", "-printtoconsole"]