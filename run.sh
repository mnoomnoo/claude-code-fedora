#!/usr/bin/env bash
docker run --rm -it \
  -v "${HOME}/.claude:/root/.claude" \
  -v "${HOME}/.claude.json:/root/.claude.json" \
  -v "$(pwd):/workspace" \
  claude-fedora43:latest "$@"
