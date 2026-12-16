#!/bin/sh
# Check the spelling and grammar of content/ with LTeX+. Use through `task spell`.
# The dictionary and the rules are the ltex.* settings in .vscode/settings.json.
set -eu

if ! command -v ltex-cli-plus >/dev/null; then
    echo "ltex-cli-plus is not installed. Install it with: brew install ltex-ls-plus" >&2
    exit 1
fi

config=$(mktemp)
trap 'rm -f "$config"' EXIT

# ltex-cli-plus needs plain JSON, so remove the // comment lines.
sed '/^[[:space:]]*\/\//d' .vscode/settings.json >"$config"

# LTeX+ comes with a Java that works, but uses JAVA_HOME instead if it is set,
# and fails if that is older than Java 21.
unset JAVA_HOME
# Hide Java's startup warnings.
export JAVA_OPTS="--enable-native-access=ALL-UNNAMED"

ltex-cli-plus --client-configuration="$config" content
echo "OK: no spelling or grammar problems."
