#!/usr/bin/env bash
set -u
image=diagnostic-tool
pass=0
fail=0

check() {
  local name=$1 expected=$2
  shift 2
  local actual
  "$@" >/dev/null 2>&1
  actual=$?
  if (( actual == expected )); then
    printf 'PASS: %s\n' "$name"
    pass=$((pass+1))
  else
    printf 'FAIL: %s (expected %s, got %s)\n' "$name" "$expected" "$actual"
    fail=$((fail+1))
  fi
}

if ! docker image inspect "$image" >/dev/null 2>&1; then
  docker build -t "$image" . || exit 1
fi
check 'help' 0 docker run --rm "$image" help
check 'system' 0 docker run --rm "$image" system
check 'disk' 0 docker run --rm "$image" disk
check 'localhost network' 0 docker run --rm "$image" network localhost
check 'invalid command' 2 docker run --rm "$image" nonsense
check 'missing command arguments' 2 docker run --rm "$image" network
check 'extra system argument' 2 docker run --rm "$image" system extra
check 'extra disk argument' 2 docker run --rm "$image" disk extra
check 'unknown host' 1 docker run --rm "$image" network invalid.invalid
printf 'Passed: %d; Failed: %d\n' "$pass" "$fail"
(( fail == 0 ))
