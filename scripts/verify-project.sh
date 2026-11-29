#!/bin/sh
# Fail closed if this checkout, Git target or release payload belongs to another project.
set -eu

expected='aalimd/ED-VC'
root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd -P)
fail() { printf 'ED-VC identity check: %s\n' "$1" >&2; exit 1; }

valid_url() {
    case "$1" in
        https://github.com/aalimd/ED-VC|https://github.com/aalimd/ED-VC.git|git@github.com:aalimd/ED-VC|git@github.com:aalimd/ED-VC.git|ssh://git@github.com/aalimd/ED-VC|ssh://git@github.com/aalimd/ED-VC.git) return 0 ;;
        *) return 1 ;;
    esac
}

check_content() {
    [ -f "$root/.project-identity" ] || fail 'identity marker missing'
    [ "$(cat "$root/.project-identity")" = "$expected" ] || fail 'wrong project identity'
    [ -f "$root/index.html" ] && [ -f "$root/demo.html" ] || fail 'presentation files missing'
    grep -Fq '<title>طب الطوارئ الاتصالي والعيادات الافتراضية' "$root/index.html" || fail 'index.html is not the ED-VC presentation'
    grep -Fq '<title>طب الطوارئ الاتصالي والعيادات الافتراضية' "$root/demo.html" || fail 'demo.html is not the ED-VC presentation'
    [ ! -e "$root/sw.js" ] && [ ! -e "$root/manifest.json" ] && [ ! -e "$root/assets/ecg-culprit.js" ] || fail 'foreign application files detected'
}

check_local() {
    top=$(git -C "$root" rev-parse --show-toplevel 2>/dev/null) || fail 'not a Git checkout'
    [ "$(CDPATH= cd -- "$top" && pwd -P)" = "$root" ] || fail 'not the repository root'
    [ "$(git -C "$root" remote)" = 'origin' ] || fail 'origin must be the only remote'
    fetch=$(git -C "$root" remote get-url --all origin) || fail 'origin fetch URL unavailable'
    push=$(git -C "$root" remote get-url --push --all origin) || fail 'origin push URL unavailable'
    valid_url "$fetch" || fail 'origin fetch URL is not the ED-VC repository'
    valid_url "$push" || fail 'origin push URL is not the ED-VC repository'
    check_content
}

case "${1:---local}" in
    --local) check_local ;;
    --content) check_content ;;
    --ci)
        [ "${GITHUB_REPOSITORY:-}" = "$expected" ] || fail 'unexpected GitHub repository'
        check_content
        ;;
    --push)
        [ "$#" -eq 3 ] || fail 'missing push target'
        [ "$2" = 'origin' ] && valid_url "$3" || fail 'push destination is not the sole ED-VC origin'
        check_local
        while read -r local_ref local_sha remote_ref remote_sha; do
            [ -n "$local_sha" ] || continue
            case "$local_ref" in '(delete)') fail 'ref deletions require explicit administrative review' ;; esac
            identity=$(git -C "$root" show "$local_sha:.project-identity" 2>/dev/null) || fail 'pushed commit has no project identity marker'
            [ "$identity" = "$expected" ] || fail 'pushed commit belongs to another project'
            for page in index.html demo.html; do
                git -C "$root" show "$local_sha:$page" 2>/dev/null | grep -Fq '<title>طب الطوارئ الاتصالي والعيادات الافتراضية' || fail 'pushed commit does not contain the ED-VC presentation'
            done
            for foreign in sw.js manifest.json assets/ecg-culprit.js; do
                if git -C "$root" cat-file -e "$local_sha:$foreign" 2>/dev/null; then fail 'pushed commit contains foreign application files'; fi
            done
        done
        ;;
    *) fail 'unknown verification mode' ;;
esac
printf '%s\n' 'ED-VC identity check: PASS'
