#!/bin/bash
# Used as the container's liveness/readiness probe.
# Fails (non-zero exit) if either RStudio or Shiny stops responding,
# regardless of whether their process is still technically alive.
set -e

curl -fsS  http://localhost:8787/ >/dev/null
curl -fsS  http://localhost:3838/ >/dev/null
