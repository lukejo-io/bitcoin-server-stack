# bitcoin-server-stack

A self-hosted Bitcoin infrastructure stack built with Docker Compose.

Current components:
- MariaDB container for future Mempool backend support
- Custom Dockerized Bitcoin Knots node with:
  - Verified release binary downloads
  - Runtime-generated configuration
  - Persistent bind-mounted blockchain storage
  - Internal RPC/ZMQ networking
  - External P2P exposure

Planned components:
- electrs
- Core Lightning
- Mempool.space
- DATUM Gateway

## Goals

- Learn Docker and containerized infrastructure deeply
- Build a reproducible self-hosted Bitcoin stack
- Keep runtime data and secrets outside Git
- Use bind-mounted persistent storage instead of opaque Docker volumes
- Keep services isolated on an internal Docker bridge network

## Current Architecture

```text
bitcoin-knots
    ├── RPC (8332)
    ├── ZMQ block feed (28332)
    ├── ZMQ tx feed (28333)
    └── P2P (8333)

mariadb
    └── internal-only database service