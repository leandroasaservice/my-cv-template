#!/bin/sh
# Check the CV and its spelling, tag the current commit, and push the tag.
# GitHub then checks the CV again. In a private repo, it can also publish the PDFs: see
# .github/workflows/release.yml.
# Use through Task. For examples, run: task --summary release
set -eu

VERSION=${CV_VERSION:-}
MSG=${CV_MSG:-}

fail() { echo "Release stopped: $1" >&2; exit 1; }

echo "$VERSION" | grep -Eq '^v[0-9]{4}\.(0[1-9]|1[0-2])(\.[0-9]+)?(-[a-z0-9][a-z0-9-]*)?$' ||
    fail "VERSION must look like v2027.01, v2027.01.1 or v2027.01-acme."
[ -n "$MSG" ] || fail "MSG is empty. Say what changed, or who it was sent to."
[ -z "$(git status --porcelain)" ] || fail "there are uncommitted changes."
if git rev-parse -q --verify "refs/tags/$VERSION" >/dev/null; then
    fail "tag $VERSION already exists."
fi

task clean
task check
task spell

git tag -a "$VERSION" -m "$MSG"
if ! git push origin "refs/tags/$VERSION"; then
    git tag -d "$VERSION"
    fail "could not push the tag, so it was removed."
fi

echo "Pushed $VERSION. Follow the run on GitHub with: gh run watch"
