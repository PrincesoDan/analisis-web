#!/usr/bin/env bash
# Serve the portfolio locally. A server (not file://) is needed because the index fetches the manifests.
cd "$(dirname "$0")" && exec python3 -m http.server "${1:-4321}"
