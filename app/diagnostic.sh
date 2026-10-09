#!/usr/bin/env bash
set -u

usage() {
  cat <<'EOF'
Usage: diagnostic <command> [arguments]

Commands:
  system           Display Linux system information
  network <host>   Resolve and check a hostname
  disk             Display disk usage
  help             Show this message
EOF
}

invalid() { printf 'Error: %s\n' "$1" >&2; usage >&2; exit 2; }

if (( $# == 0 )); then invalid 'missing command'; fi
command_name=$1
shift
case "$command_name" in
  help|-h|--help)
    (( $# == 0 )) || invalid 'help does not accept arguments'
    usage
    ;;
  system)
    (( $# == 0 )) || invalid 'system does not accept arguments'
    printf 'Hostname: %s\n' "$(hostname)"
    printf 'User: %s\n' "$(id -un)"
    printf 'Date: %s\n' "$(date '+%Y-%m-%d %H:%M:%S %Z')"
    printf 'Kernel: %s\n' "$(uname -r)"
    printf 'Operating system: %s\n' "$(. /etc/os-release && printf '%s' "$PRETTY_NAME")"
    printf 'Uptime: %s\n' "$(uptime -p)"
    printf 'CPU: %s\n' "$(awk -F: '/^model name/ {sub(/^[[:space:]]+/, "", $2); print $2; exit}' /proc/cpuinfo)"
    free -h || exit 1
    ;;
  disk)
    (( $# == 0 )) || invalid 'disk does not accept arguments'
    df -h / || { echo 'Error: could not read disk usage' >&2; exit 1; }
    ;;
  network)
    (( $# == 1 )) || invalid 'network requires exactly one host'
    host=$1
    [[ -n "$host" && "$host" != -* && "$host" != *[[:space:]]* ]] || invalid 'invalid hostname'
    printf 'Resolving %s...\n' "$host"
    if ! getent ahosts "$host"; then
      printf 'Error: unable to resolve %s\n' "$host" >&2
      exit 1
    fi
    if ping -c 1 -W 2 "$host" >/dev/null 2>&1; then
      printf 'Ping: successful\n'
    else
      printf 'Error: ping failed for %s\n' "$host" >&2
      exit 1
    fi
    ;;
  *) invalid "unknown command: $command_name" ;;
esac
