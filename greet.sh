#!/usr/bin/env bash
# Returns a greeting for the given name.
greet() {
  local name="$1"
  if [ -z "$name" ]; then
    echo "Hello, stranger!"
  else
    echo "Hello, $name!"
  fi
}
