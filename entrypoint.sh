#!/usr/bin/env bash
set -euo pipefail

# Lightweight entrypoint: preserve current working dir and execute passed command
# Example: docker run --rm -it image_name python script.py
exec "$@"
