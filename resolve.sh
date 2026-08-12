set -euo pipefail

VERSION="$(curl -fsSL "https://api.github.com/repos/GDQuest/GDScript-formatter/releases/latest" | jq -r '.tag_name')"

if [[ "$VERSION" == "null" ]]; then
    echo "::error title=Version Resolution::Failed to resolve GDScript Formatter version."
    exit 1
fi

echo "Using GDScript Formatter $VERSION"
echo "version=$VERSION" >> "$GITHUB_OUTPUT"
