FROM debian:bookworm-slim

ARG KNOTS_VERSION=29.3.knots20260210+bip110-v0.4.1
ARG KNOTS_ARCHIVE=bitcoin-${KNOTS_VERSION}-aarch64-linux-gnu.tar.gz
ARG KNOTS_SHA256=6ec0c35f57e761e8434e62af1ac3eb1330e5a7c669c092d90c368c24e207c62d
ARG KNOTS_URL=https://github.com/dathonohm/bitcoin/releases/download/v29.3.knots20260210%2Bbip110-v0.4.1/${KNOTS_ARCHIVE}
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        tar \
    && rm -rf /var/lib/apt/lists/*

RUN curl -L "${KNOTS_URL}" -o "/tmp/${KNOTS_ARCHIVE}" \
    && echo "${KNOTS_SHA256}  /tmp/${KNOTS_ARCHIVE}" | sha256sum -c - \
    && tar -xzf "/tmp/${KNOTS_ARCHIVE}" -C /tmp \
    && install -m 0755 /tmp/bitcoin-${KNOTS_VERSION}/bin/bitcoind /usr/local/bin/bitcoind \
    && install -m 0755 /tmp/bitcoin-${KNOTS_VERSION}/bin/bitcoin-cli /usr/local/bin/bitcoin-cli \
    && rm -rf "/tmp/${KNOTS_ARCHIVE}" "/tmp/bitcoin-${KNOTS_VERSION}"

COPY docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh
RUN chmod +x /usr/local/bin/docker-entrypoint.sh

ENTRYPOINT ["docker-entrypoint.sh"]
CMD ["bitcoind", "-printtoconsole"]