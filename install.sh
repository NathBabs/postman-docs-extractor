#!/usr/bin/env sh
set -eu

APP_NAME="postman-extract"
VERSION="1.1.0"

# Change this after creating the GitHub repo, e.g.
# REPO="your-github-username/postman-docs-extractor"
REPO="YOUR_GITHUB_USERNAME/postman-docs-extractor"
RAW_BASE="https://raw.githubusercontent.com/${REPO}/main"
DOWNLOAD_URL="${RAW_BASE}/${APP_NAME}"

say() { printf '%s\n' "$1"; }

has_cmd() { command -v "$1" >/dev/null 2>&1; }

say ""
say "📄 Installing ${APP_NAME} v${VERSION}..."

if ! has_cmd python3; then
  say "❌ python3 is required but was not found."
  say "Install Python 3 first, then run this installer again."
  exit 1
fi

if ! has_cmd curl; then
  say "❌ curl is required but was not found."
  exit 1
fi

# Prefer user-local install; no sudo needed.
INSTALL_DIR="${HOME}/.local/bin"
mkdir -p "$INSTALL_DIR"
TARGET="${INSTALL_DIR}/${APP_NAME}"

say "→ Downloading ${DOWNLOAD_URL}"
if ! curl -fsSL "$DOWNLOAD_URL" -o "$TARGET"; then
  say ""
  say "❌ Download failed."
  say "Make sure the GitHub repo exists and install.sh has the correct REPO value:"
  say "   ${REPO}"
  exit 1
fi

chmod +x "$TARGET"

say "✅ Installed to: ${TARGET}"

case ":$PATH:" in
  *":${INSTALL_DIR}:"*)
    PATH_OK=1
    ;;
  *)
    PATH_OK=0
    ;;
esac

say ""
if [ "$PATH_OK" -eq 0 ]; then
  say "⚠️  ${INSTALL_DIR} is not currently in your PATH."
  say "Add this line to your shell config:"
  say ""
  say "   export PATH=\"\$HOME/.local/bin:\$PATH\""
  say ""
  say "For zsh on macOS, run:"
  say "   echo 'export PATH=\"\$HOME/.local/bin:\$PATH\"' >> ~/.zshrc && source ~/.zshrc"
  say ""
fi

say "Helpful commands:"
say ""
say "  postman-extract docs"
say "      Show full usage docs"
say ""
say "  postman-extract --url \"https://docs.korapay.com/#8a602daa-6e83-4118-9ff3-ba8c09ab6f48\""
say "      Extract a docs section to Markdown"
say ""
say "  postman-extract --url \"https://docs.korapay.com/#8a602daa-...\" -o output.md"
say "      Extract and save to a specific file"
say ""
say "  postman-extract --serve --port 3000"
say "      Start the web UI at http://localhost:3000"
say ""
say "  postman-extract --version"
say "      Show installed version"
say ""
say "Done. 🎉"
