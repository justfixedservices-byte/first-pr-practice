#!/usr/bin/env bash
# Basic assertions for greet.sh
set -euo pipefail
cd "$(dirname "$0")/.."
source greet.sh

assert_eq() {
  local expected="$1" actual="$2" desc="$3"
  if [ "$expected" != "$actual" ]; then
    echo "FAIL: $desc (expected '$expected', got '$actual')"
    exit 1
  fi
  echo "PASS: $desc"
}

assert_eq "Hello, World!" "$(greet "World")" "greets a given name"
assert_eq "Hello, stranger!" "$(greet "")" "falls back for an empty name"

echo "All tests passed."
