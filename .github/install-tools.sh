#!/bin/bash
# Install a tool for Linux: `install-tools.sh texlive` or `install-tools.sh ltex`. It goes in
# ~/tools, which GitHub caches, so this only runs if this script or tl_packages changed, or
# if the cache expired.
set -euo pipefail

tools=${TOOLS:-$HOME/tools}

install_texlive() {
    # CTAN redirects to a random mirror. Use the same one for the whole attempt.
    repo=$(curl -fsSLI -o /dev/null -w '%{url_effective}' \
        https://mirror.ctan.org/systems/texlive/tlnet/)
    echo "Installing TeX Live from $repo"
    curl -fsSL "${repo%/}/install-tl-unx.tar.gz" | tar -xz --strip-components=1

    cat >profile <<PROFILE
selected_scheme scheme-infraonly
TEXDIR $tools/texlive
TEXMFLOCAL $tools/texlive/texmf-local
TEXMFSYSCONFIG $tools/texlive/texmf-config
TEXMFSYSVAR $tools/texlive/texmf-var
instopt_adjustpath 0
tlpdbopt_autobackup 0
tlpdbopt_create_formats 0
tlpdbopt_install_docfiles 0
tlpdbopt_install_srcfiles 0
PROFILE
    ./install-tl --repository="$repo" --profile=profile
    PATH=$(echo "$tools"/texlive/bin/*):$PATH

    # shellcheck disable=SC2046 # One argument per package.
    tlmgr install $(sed 's/#.*//' "$here/tl_packages")
    # Build only the format that the CV uses, because the others are slow to build.
    fmtutil-sys --byfmt pdflatex
}

install_ltex() {
    version=19.0.0
    sha256=17a8e662883c9e55bae1549c491cd09b8dafbabe7d2778f4461470f577a0d80b
    curl -fsSL -o ltex.tar.gz \
        "https://github.com/ltex-plus/ltex-ls-plus/releases/download/$version/ltex-ls-plus-$version-linux-x64.tar.gz"
    echo "$sha256  ltex.tar.gz" | sha256sum -c
    mkdir "$tools/ltex"
    tar -xzf ltex.tar.gz -C "$tools/ltex" --strip-components=2

    # LTeX+ loads the spelling of every language it finds, which is almost half of its
    # running time. Keep English and Portuguese, for the CV, and Spanish and Catalan, because
    # it doesn't start without them. If your CV is in another language, keep its files too.
    find "$tools/ltex/lib" \( -name 'language-*' -o -name '*-dict*' -o -name 'hanlp-*' \
        -o -name 'lucene-gosen-*' -o -name 'morfologik-ukrainian-*' \) \
        ! -name 'language-detector-*' \
        ! -name 'language-en-*' ! -name 'english-*' \
        ! -name 'language-pt-*' ! -name 'portuguese-*' \
        ! -name 'language-es-*' ! -name 'spanish-*' \
        ! -name 'language-ca-*' ! -name 'catalan-*' -delete
}

here=$(cd "$(dirname "$0")" && pwd)
tool=$1

# Downloads can fail, so try 3 times. Each attempt is a new process, because `set -e` is off
# inside an `if`.
if [ "${2:-}" != once ]; then
    for attempt in 1 2 3; do
        if "$here/install-tools.sh" "$tool" once; then exit; fi
        echo "Installing $tool: attempt $attempt failed." >&2
    done
    exit 1
fi

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
rm -rf "${tools:?}/$tool"
mkdir -p "$tools"
cd "$work"
"install_$tool"
