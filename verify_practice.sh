#!/usr/bin/env bash
# Compile and exercise a curated subset of historical C programs independently.
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
tmp="$(mktemp -d)"
trap 'rm -rf -- "$tmp"' EXIT
compiler="${CC:-gcc}"
checks=0
compile() {
  "$compiler" -x c -std=c11 -Wall -Wextra -Wpedantic "$1" -o "$tmp/$2"
}
normalize() {
  awk '{$1=$1; if (NF) print}' ORS=' ' | sed 's/ $//'
}
check() {
  local name="$1" input="$2" expected="$3" actual
  actual="$(printf '%b' "$input" | timeout 5 "$tmp/$name" | normalize)"
  if [[ "$actual" != "$expected" ]]; then
    printf 'FAIL: %s; expected <%s>, received <%s>\n' "$name" "$expected" "$actual" >&2
    exit 1
  fi
  checks=$((checks + 1))
  printf 'PASS: %s => %s\n' "$name" "$actual"
}
compile "Hello world .c" hello
compile "Even or Odd" parity
compile "Prime" prime
compile "Matrix Addition" matrix
compile "Maximum of an Array" maximum
compile "Element search in an Array" search
compile "Row wise sum of a matrix" rows
check hello '' 'Hello World'
check parity '0\n' 'Even'
check parity '8\n' 'Even'
check parity '-3\n' 'Odd'
check prime '1\n' 'Not Prime'
check prime '2\n' 'Prime'
check prime '13\n' 'Prime'
check prime '21\n' 'Not Prime'
check matrix '2 2\n1 2\n3 4\n2 2\n5 6\n7 8\n' '6 8 10 12'
check matrix '1 2\n-1 2\n1 2\n1 -2\n' '0 0'
check maximum '4\n-9 -3 -15 -6\n' '-3'
check maximum '1\n7\n' '7'
check search '5\n1 2 3 2 4\n2\n' 'True'
check search '3\n1 2 3\n5\n' 'False'
check rows '2 3\n1 2 3\n-1 -2 -3\n' '6 -6'
check rows '1 1\n0\n' '0'
printf '\nVerified 7 compiled source files; %s passing behavior checks.\n' "$checks"
