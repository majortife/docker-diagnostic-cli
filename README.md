# Assignment 2 - Dockerized Diagnostic CLI

A Bash command-line tool for checking system information, disk usage and network connectivity inside a Docker container.

## Requirements

- Docker with the Docker Compose plugin
- Bash (for running the local test scripts)
- Git

## Build

```bash
docker build -t diagnostic-tool .
```

## Commands

```bash
docker run --rm diagnostic-tool help
docker run --rm diagnostic-tool system
docker run --rm diagnostic-tool disk
docker run --rm diagnostic-tool network localhost
```

The `system` command prints Linux information from the container. `disk` shows the container's view of the root filesystem. `network` resolves the supplied hostname and attempts one ping.

## Docker Compose

```bash
docker compose run --rm diagnostic system
```

## Exit codes

- `0` - Command completed successfully
- `1` - Runtime or network check failed
- `2` - Invalid command or input

For example, `network` without a hostname exits with `2`. A hostname that cannot be resolved exits with `1`.

## Tests

```bash
chmod +x app/*.sh test.sh grade.sh
./test.sh
./grade.sh
```

The tests cover help, system, disk, network, invalid commands and argument handling. `grade.sh` is a local checker based on the assignment requirements, not the instructor's original grading script.

## Notes

- The Docker image uses Alpine Linux and installs the utilities needed by the Bash scripts.
- The `.dockerignore` excludes Git files, logs and local files that are not needed in the image.
- Network checks depend on the container's network access. ICMP traffic can be blocked by some networks.
- This project is intended to run locally; no cloud deployment is needed.
