#!/usr/bin/env bash
# Regenerate the "What each catalog ships" table in COMPATIBILITY.md from the
# okderators-catalog-index release branches.
#
# For every package and branch it reports the head of the package's default
# channel, the version of that bundle, and its olm.maxOpenShiftVersion when that
# is lower than the OKD release the branch is for.
#
# Usage: scripts/compatibility-matrix.sh [catalog-index checkout]
#   Without an argument the catalog index is cloned into a temporary directory.
# Requires: bash, git, tar, yq (mikefarah v4), jq.
set -euo pipefail

REPO_ROOT=$(cd "$(dirname "$0")/.." && pwd)
DOC="$REPO_ROOT/COMPATIBILITY.md"
CATALOG_REPO=${CATALOG_REPO:-https://github.com/okd-project/okderators-catalog-index.git}

# Catalog branch -> OKD release and Kubernetes version, oldest first.
BRANCHES=(release-4.20 release-4.21 release-4.22 release-5.0)
okd_of()  { echo "${1#release-}"; }
kube_of() { case $1 in release-4.20) echo 1.33 ;; release-4.21) echo 1.34 ;; release-4.22) echo 1.35 ;; release-5.0) echo 1.36 ;; esac; }

if [ $# -ge 1 ]; then
    CAT=$(cd "$1" && pwd)
else
    CAT=$(mktemp -d)
    trap 'rm -rf "$CAT"' EXIT
    git clone -q --no-checkout "$CATALOG_REPO" "$CAT"
fi
git -C "$CAT" fetch -q origin "${BRANCHES[@]}"

# OKD 5.x continues the 4.y minor numbering: 5.0 is 4.23 for OLM.
minor() {
    local major=${1%%.*} rest=${1#*.}
    if [ "$major" -ge 5 ]; then echo $((23 + rest)); else echo "$rest"; fi
}

# Print "version<TAB>maxOpenShiftVersion" for the default-channel head of a
# package on a branch, or nothing if the package is not on that branch.
head_of() {
    local branch=$1 pkg=$2 tmp
    tmp=$(mktemp -d)
    git -C "$CAT" archive "origin/$branch" "catalog/$pkg" 2>/dev/null | tar -x -C "$tmp" 2>/dev/null || { rm -rf "$tmp"; return 0; }
    find "$tmp/catalog/$pkg" -name '*.yaml' -o -name '*.yml' -o -name '*.json' \
        | xargs yq -o=json ea '.' \
        | jq -rs '
            (map(select(.schema == "olm.package")) | first | .defaultChannel) as $ch
            | (map(select(.schema == "olm.channel" and .name == $ch)) | first | .entries) as $e
            | ([$e[].name] - [$e[].replaces // empty] - [$e[].skips[]? // empty]) as $heads
            | map(select(.schema == "olm.bundle" and (.name | IN($heads[]))))
            | map(
                ([.properties[] | select(.type == "olm.package") | .value.version] | first) as $v
                | ([.properties[] | select(.type == "olm.maxOpenShiftVersion") | .value | tostring] | first) as $max
                | "\($v)\t\($max // "")")
            | join("\n")'
    rm -rf "$tmp"
}

packages=$(for b in "${BRANCHES[@]}"; do git -C "$CAT" ls-tree --name-only "origin/$b" catalog/; done \
    | sed 's|^catalog/||' | sort -u)

table=$(
    printf '| package |'; for b in "${BRANCHES[@]}"; do printf ' `%s` (OKD %s, K8s %s) |' "$b" "$(okd_of "$b")" "$(kube_of "$b")"; done; echo
    printf '|---|'; for _ in "${BRANCHES[@]}"; do printf '%s' '---|'; done; echo
    for pkg in $packages; do
        printf '| %s |' "$pkg"
        for b in "${BRANCHES[@]}"; do
            cell=""
            while IFS=$'\t' read -r v max; do
                [ -z "$v" ] && continue
                c=$v
                if [ -n "$max" ] && [ "$(minor "$max")" -lt "$(minor "$(okd_of "$b")")" ]; then
                    c="$c ❌ max OKD $max"
                fi
                cell=${cell:+$cell<br>}$c
            done < <(head_of "$b" "$pkg")
            printf ' %s |' "${cell:-–}"
        done
        echo
    done
)

begin='<!-- BEGIN GENERATED: scripts/compatibility-matrix.sh -->'
end='<!-- END GENERATED -->'
generated=$(printf '%s\n\nGenerated from okderators-catalog-index %s.\n\n%s\n\n%s' \
    "$begin" "$(for b in "${BRANCHES[@]}"; do printf '`%s` %s, ' "$b" "$(git -C "$CAT" rev-parse --short "origin/$b")"; done | sed 's/, $//')" \
    "$table" "$end")

GEN=$generated B=$begin E=$end awk '
    $0 == ENVIRON["B"] { print ENVIRON["GEN"]; skip = 1; next }
    $0 == ENVIRON["E"] { skip = 0; next }
    !skip' "$DOC" > "$DOC.tmp"
mv "$DOC.tmp" "$DOC"
echo "Updated $DOC"
