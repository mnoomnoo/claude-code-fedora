# claude-code-fedora

Fedora 43 Docker image with [Claude Code](https://claude.ai/code) CLI pre-installed. Run Claude Code in an isolated container using your host's existing authentication — no re-login required.

## Prerequisites

- Docker installed and running
- Claude Code authenticated on your host (`~/.claude/.credentials.json` must exist)

## Build

```bash
docker build -t claude-code-fedora:latest .
```

## Usage

### Convenience script

```bash
./run.sh                   # interactive session
./run.sh --version         # check CLI version
./run.sh "explain this"    # pass a prompt directly
```

### Docker Compose

```bash
docker compose run --rm claude
```

### Manual

```bash
docker run --rm -it \
  -v "${HOME}/.claude/.credentials.json:/root/.claude/.credentials.json:ro" \
  -v "${HOME}/.claude/settings.json:/root/.claude/settings.json:ro" \
  -v "$(pwd):/workspace" \
  claude-code-fedora:latest
```

## How it works

- **Credentials** — `~/.claude/.credentials.json` is mounted read-only into the container, so no re-authentication is needed.
- **Settings** — `~/.claude/settings.json` is also mounted read-only, so your host Claude settings apply inside the container.
- **Workspace** — The directory you run `run.sh` from is mounted at `/workspace`, giving Claude access to your local files.
