#!/usr/bin/env bash
set -u

# Run from the vhdl-riscv high-abstraction repository root.
# By default this skips store tests and program tests.
# You can also pass specific test.asm paths as arguments.

if [[ ! -f Makefile || ! -d tests/instructions ]]; then
  echo "Run this from the vhdl-riscv repository root." >&2
  exit 1
fi

if [[ "$#" -gt 0 ]]; then
  tests=("$@")
else
  mapfile -t tests < <(
    find tests/instructions -path '*/test.asm' \
      ! -path 'tests/instructions/s/*' \
      ! -path 'tests/instructions/prg/*' \
      | sort
  )
fi

passed=0
failed=0

for testfile in "${tests[@]}"; do
  testdir="$(dirname "$testfile")"
  expected="$testdir/test.memdump"

  echo "==> $testfile"
  rm -f output/MemDump.txt

  # These rewritten tests may fail old trace/regdump comparisons.
  # We only need the freshly generated memory dump here.
  make "$testfile"
  status=$?

  if [[ -s output/MemDump.txt ]]; then
    cp output/MemDump.txt "$expected"
    echo "    wrote $expected"
    passed=$((passed + 1))
  else
    echo "    ERROR: no output/MemDump.txt generated for $testfile (make exit $status)" >&2
    failed=$((failed + 1))
  fi
done

echo
echo "Memdump generation complete: $passed written, $failed failed."

if [[ "$failed" -ne 0 ]]; then
  exit 1
fi

# signed ~BASH god~
# Praise be to chatgpt
