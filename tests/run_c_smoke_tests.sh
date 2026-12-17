#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

compile() {
  local source="$1"
  local name="$2"
  gcc -x c -std=c11 -Wall -Wextra -pedantic \
    -fsanitize=address,undefined -fno-omit-frame-pointer -g \
    "$root/1st sem/$source" -o "$tmp/$name"
}

check_contains() {
  local executable="$1"
  local input="$2"
  local expected="$3"
  printf '%b' "$input" | "$tmp/$executable" > "$tmp/output.txt"
  grep -Fq "$expected" "$tmp/output.txt"
}

compile "Adding3numbers" add3_plain
compile "Code.c" ascending
compile "Dividing3num.c" divide3
compile "Multiplying3.c" multiply3
compile "Subtracting3num.c" subtract3
compile "adding2numbersin.c" add2_fixed
compile "adding3num.c" add3
compile "arthmaticalcalcultionin.c" arithmetic
compile "dividing2numberin.c" divide2_fixed
compile "forloop.c" name_for
compile "ifelsestatementin.c" ifelse_fixed
compile "multyplying2numbersin.c" multiply2_fixed
compile "numbersusingforloop.c" numbers_for
compile "numbersusingwhileloop.c" numbers_while
compile "numberusingdowhile.c" numbers_do
compile "subtracting2numbersin.c" subtract2_fixed
compile "usingdowhileloop.c" name_do
compile "usingwhileloop.c" name_while

check_contains add3_plain $'1\n2\n3\n' "Sum:6"
check_contains ascending $'2\n5\n9\n' "TRUE"
check_contains divide3 $'24\n3\n2\n' "Division Of Three Numbers: 4"
check_contains multiply3 $'2\n3\n4\n' "Multiplication Of Three Numbers:24"
check_contains subtract3 $'10\n3\n2\n' "Subtraction Of Three Numbers:5"
check_contains add2_fixed '' "9"
check_contains add3 $'1\n2\n3\n' "Sum:6"
check_contains arithmetic '' "4986"
check_contains divide2_fixed '' "1"
check_contains ifelse_fixed '' "The Condition is true"
check_contains multiply2_fixed '' "56"
check_contains subtract2_fixed '' "3"

printf '1\n0\n2\n' | "$tmp/divide3" > "$tmp/divide-zero.txt" || true
grep -Fq "Division by zero" "$tmp/divide-zero.txt"

if printf 'abc\n' | "$tmp/ascending" > /dev/null 2>&1; then
  echo "Invalid input was accepted by Code.c" >&2
  exit 1
fi

"$tmp/name_for" > "$tmp/output.txt"
test "$(grep -cF 'SALMAN LAREB KHAN:)' "$tmp/output.txt")" -eq 18

"$tmp/numbers_for" > "$tmp/output.txt"
test "$(grep -cF 'number ;' "$tmp/output.txt")" -eq 19
grep -Fq 'number ;1' "$tmp/output.txt"
grep -Fq 'number ;19' "$tmp/output.txt"

"$tmp/numbers_while" > "$tmp/output.txt"
test "$(grep -cF 'numbers ;' "$tmp/output.txt")" -eq 19

"$tmp/numbers_do" > "$tmp/output.txt"
test "$(grep -cF 'numebers;' "$tmp/output.txt")" -eq 10

"$tmp/name_do" > "$tmp/output.txt"
test "$(grep -cF 'Salman Lareb Khan' "$tmp/output.txt")" -eq 10

"$tmp/name_while" > "$tmp/output.txt"
test "$(grep -cF 'Salman Lareb Khan' "$tmp/output.txt")" -eq 50

echo "Runtime smoke tests passed for all 18 C exercises."
