#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
BIN="$TMP/bin"
mkdir -p "$BIN"
export CALL_LOG="$TMP/calls"
PATH="$BIN:/usr/bin:/bin"
export PATH

cat > "$BIN/systemctl" <<'SH'
#!/usr/bin/env bash
if [[ "$1" == "show" ]]; then
    case "$*" in
        *LoadState*) printf '%s\n' loaded ;;
        *ActiveState*) printf '%s\n' active ;;
        *) exit 2 ;;
    esac
else
    printf '%s\n' "$*" >> "$CALL_LOG"
fi
SH

cat > "$BIN/journalctl" <<'SH'
#!/usr/bin/env bash
printf '%s\n' "$*" >> "$CALL_LOG"
SH

cat > "$BIN/pgrep" <<'SH'
#!/usr/bin/env bash
[[ "${2:-}" == "${PGREP_MATCH:-}" ]]
SH
chmod +x "$BIN/systemctl" "$BIN/journalctl" "$BIN/pgrep"

fail() {
    echo "FAIL: $*" >&2
    exit 1
}

assert_contains() {
    local output="$1" expected="$2"
    [[ "$output" == *"$expected"* ]] || fail "expected output to contain: $expected"
}

output="$("$ROOT/sigmaos-mysql" --help 2>&1)" || fail "--help returned failure"
assert_contains "$output" "Usage:"

touch "$BIN/mysqld"
chmod +x "$BIN/mysqld"
output="$("$ROOT/sigmaos-mysql" status 2>&1)" || fail "status failed"
assert_contains "$output" "unit: active"
assert_contains "$output" "binary/process: present"

rm "$BIN/mysqld"
touch "$BIN/mariadbd"
chmod +x "$BIN/mariadbd"
output="$("$ROOT/sigmaos-mysql" status 2>&1)" || fail "status failed for mariadbd"
assert_contains "$output" "binary/process: present"

rm "$BIN/mariadbd"
output="$(PGREP_MATCH=mariadbd "$ROOT/sigmaos-mysql" status 2>&1)" || fail "status failed for process fallback"
assert_contains "$output" "binary/process: present"

: > "$CALL_LOG"
"$ROOT/sigmaos-mysql" logs -n 0
assert_contains "$(cat "$CALL_LOG")" "-n 0"

: > "$CALL_LOG"
if "$ROOT/sigmaos-mysql" logs -n -1 >/dev/null 2>&1; then
    fail "negative log count was accepted"
fi
[[ ! -s "$CALL_LOG" ]] || fail "journalctl ran for an invalid log count"

if "$ROOT/sigmaos-mysql" status unexpected >/dev/null 2>&1; then
    fail "status accepted an unexpected argument"
fi

echo "PASS: SigmaOS-mysql CLI and status checks"
