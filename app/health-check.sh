#!/usr/bin/env bash
set -u
# Simple check for the container's diagnostic command.
"$(dirname "$0")/diagnostic.sh" help >/dev/null || exit 1
"$(dirname "$0")/diagnostic.sh" system >/dev/null || exit 1
exit 0
