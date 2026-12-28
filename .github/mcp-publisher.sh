#!/usr/bin/env bash
# Fetches the MCP Registry's publisher at the one version both workflows use, checked by its hash,
# into ./mcp-publisher (once per job).
set -euo pipefail
url=https://github.com/modelcontextprotocol/registry/releases/download/v1.8.8/mcp-publisher_linux_amd64.tar.gz
sha256=09f1fa70ee146b640584274a1a6b2b8a0310b05d4321fa9224e6df6a016d67f4
[ -x mcp-publisher ] && exit 0
curl -fsSL -o mcp-publisher.tar.gz "$url"
echo "$sha256  mcp-publisher.tar.gz" | sha256sum -c -
tar xzf mcp-publisher.tar.gz mcp-publisher
