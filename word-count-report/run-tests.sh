#!/usr/bin/env bash
set -euo pipefail

# Install test dependencies (do not include in Dockerfile)
python3 -m pip install --upgrade pip
python3 -m pip install -r "$TEST_DIR/requirements.txt"

# Run pytest in the tests directory
pytest -q "$TEST_DIR" --maxfail=1
