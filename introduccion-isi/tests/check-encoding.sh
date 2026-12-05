#!/usr/bin/env bash
# Checks that the .psc files in the working tree are the way PSeInt for Windows writes
# them: ISO-8859-1 with CRLF line endings (see .gitattributes). A file with accents
# that is still valid UTF-8, or with bare LF line endings, means the
# working-tree-encoding conversion did not run.
set -uo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
failed=0
checked=0
while IFS= read -r -d '' f; do
    checked=$((checked + 1))
    name="${f#"$repo"/}"
    if ! perl -0777 -ne '$lf = () = /\n/g; $crlf = () = /\r\n/g; exit($lf > 0 && $lf == $crlf ? 0 : 1)' "$f"; then
        echo "FAIL  $name: not every line ends with CRLF"; failed=$((failed + 1))
    fi
    if LC_ALL=C grep -q '[^ -~[:cntrl:]]' "$f" && iconv -f UTF-8 -t UTF-8 "$f" > /dev/null 2>&1; then
        echo "FAIL  $name: has accents in UTF-8, PSeInt expects ISO-8859-1"; failed=$((failed + 1))
    fi
done < <(find "$repo/introduccion-isi" "$repo/entrega-2022" -name '*.psc' -print0)

echo "$checked .psc files checked, $failed problems"
[[ $checked -gt 0 && $failed -eq 0 ]]
