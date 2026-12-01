#!/usr/bin/env bash
# Runs the PSeInt programs with the inputs in tests/casos/ and compares what they
# print with the expected output. Each case is a pair of files:
#
#   casos/<program>__<case>.in    what the user types, one value per line
#   casos/<program>__<case>.out   what the program has to print
#
# The interpreter shows "> " for every Leer and does not echo the input (it comes from
# a pipe, not from the keyboard), so the .out files have the prompts glued together.
#
#   tests/run-tests.sh            check every program and every case
#   tests/run-tests.sh --update   rewrite the .out files from the current output
#
# PSEINT_HOME points to an extracted PSeInt for Linux; tests/get-pseint.sh downloads it.
set -uo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "$here/.." && pwd)"
repo="$(cd "$root/.." && pwd)"
pseint_home="${PSEINT_HOME:-$repo/.pseint/pseint}"
pseint="$pseint_home/bin/pseint"
update=false
[[ "${1:-}" == "--update" ]] && update=true

if [[ ! -x "$pseint" ]]; then
    echo "PSeInt not found in $pseint_home (run tests/get-pseint.sh)" >&2
    exit 2
fi

# The course used the "Flexible" profile. On top of it, the maintained programs must
# define every variable, initialise it before using it, end each statement with ";"
# and assign with "<-" (not "=").
flexible=(--nouser "--profile=$pseint_home/perfiles/Flexible")
strict=("${flexible[@]}" --force_define_vars=1 --force_init_vars=1 --force_semicolon=1
        --lazy_syntax=0 --overload_equal=0)
# They also have to load with PSeInt's own "Estricto" profile.
estricto=(--nouser "--profile=$pseint_home/perfiles/Estricto")

# The .psc files are ISO-8859-1 on disk (see .gitattributes); the cases are UTF-8.
run() {
    local source="$1" input="$2"
    shift 2
    iconv -f UTF-8 -t ISO-8859-1 < "$input" | "$pseint" "$source" "$@" | iconv -f ISO-8859-1 -t UTF-8
}

passed=0
failed=0
fail() { echo "FAIL  $1"; failed=$((failed + 1)); }
pass() { passed=$((passed + 1)); }

# 1. Syntax: every program has to load without errors.
while IFS= read -r -d '' source; do
    output="$(run "$source" /dev/null --norun "${strict[@]}"; run "$source" /dev/null --norun "${estricto[@]}")"
    if [[ -n "$output" ]]; then fail "syntax ${source#"$repo"/}"; echo "$output" | sed 's/^/      /'; else pass; fi
done < <(find "$root" -name '*.psc' -not -path "$here/*" -print0 | sort -z)

# The delivered programs are kept as they were; they only have to load with the
# profile of the course.
while IFS= read -r -d '' source; do
    output="$(run "$source" /dev/null --norun "${flexible[@]}")"
    if [[ -n "$output" ]]; then fail "syntax ${source#"$repo"/}"; echo "$output" | sed 's/^/      /'; else pass; fi
done < <(find "$repo/entrega-2022" -name '*.psc' -print0 | sort -z)

# 2. Behaviour: each case against its expected output.
for input in "$here"/casos/*.in; do
    name="$(basename "$input" .in)"
    program="${name%%__*}"
    source="$(find "$root" -name "$program.psc" -not -path "$here/*" | head -n 1)"
    expected="${input%.in}.out"
    if [[ -z "$source" ]]; then fail "$name (no program $program.psc)"; continue; fi

    actual="$(run "$source" "$input" "${strict[@]}")"
    if grep -qE 'ERROR [0-9]+:' <<< "$actual"; then
        fail "$name"; echo "$actual" | sed 's/^/      /'; continue
    fi
    if $update; then
        printf '%s\n' "$actual" > "$expected"
        pass
    elif [[ ! -f "$expected" ]]; then
        fail "$name (missing ${expected#"$repo"/})"
    elif diff -u "$expected" <(printf '%s\n' "$actual") > /dev/null; then
        pass
    else
        fail "$name"
        diff -u "$expected" <(printf '%s\n' "$actual") | sed 's/^/      /'
    fi
done

echo
echo "$passed passed, $failed failed"
[[ $failed -eq 0 ]]
