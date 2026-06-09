#!/bin/sh
set -e

mkdir -p /root/.bitcoin

cat > /root/.bitcoin/bitcoin.conf <<EOF
server=1
txindex=1
consensusrules=rdts

rpcuser=${BITCOIN_RPC_USER}
rpcpassword=${BITCOIN_RPC_PASSWORD}

rpcbind=0.0.0.0
rpcallowip=172.16.0.0/12

zmqpubrawblock=tcp://0.0.0.0:28332
zmqpubrawtx=tcp://0.0.0.0:28333
EOF

exec "$@"