# Dockerized Diagnostic CLI

A Bash command-line tool for checking system information, disk usage, and network connectivity inside an Alpine Linux Docker container.

## Requirements
- Docker with the Docker Compose plugin
- Bash (for running local test scripts)
- Git

## Build
```bash
docker build -t diagnostic-tool .
```

## Usage

Run commands directly with `docker run`:
```bash
docker run --rm diagnostic-tool help
docker run --rm diagnostic-tool system
docker run --rm diagnostic-tool disk
docker run --rm diagnostic-tool network localhost
```

- `system` — Prints Linux system details from inside the container.
- `disk` — Shows the container's view of the root filesystem.
- `network <hostname>` — Resolves the supplied hostname and sends a single ping.

### Docker Compose
```bash
docker compose run --rm diagnostic system
```

## Exit Codes
- `0` — Command completed successfully
- `1` — Runtime or network check failed (e.g., hostname could not be resolved)
- `2` — Invalid command or missing/invalid input (e.g., running `network` without a hostname)

## Testing
Run the test suite to verify command outputs, exit codes, and argument handling:
```bash
chmod +x app/*.sh test.sh
./test.sh
```

## Notes
- Built on **Alpine Linux** with the required network and system utilities installed.
- Uses `.dockerignore` to keep Git history, logs, and local files out of the image build context.
- Network checks depend on the container's network access, and ICMP traffic may be blocked in some environments.
