#!/usr/bin/env bash
# One-command self-contained Linux (CachyOS / Arch / Debian / Fedora) bootstrap
# for Phamtin147/personal-skill-rule.
# Installs global rules, Antigravity plugin skills/rules/assets, and bundled offline REA MCP server.
set -euo pipefail

SKIP_MCP=0
WITH_REA=0
LATEST_ONLINE=0
for arg in "$@"; do
  case "$arg" in
    --skip-mcp) SKIP_MCP=1 ;;
    --with-rea) WITH_REA=1 ;;
    --latest-online) LATEST_ONLINE=1 ;;
  esac
done

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
GEMINI_DIR="${HOME}/.gemini"
PLUGIN_DIR="${GEMINI_DIR}/config/plugins/personal-skill-rule"
MCP_CFG="${GEMINI_DIR}/config/mcp_config.json"

echo "[1/4] Syncing global rule -> ~/.gemini/GEMINI.md"
mkdir -p "${GEMINI_DIR}"
LOCAL_SUFFIX=""
if [[ -f "${GEMINI_DIR}/GEMINI.md" ]] && grep -q "^# Operator Override" "${GEMINI_DIR}/GEMINI.md"; then
  LOCAL_SUFFIX="$(awk '/^# Operator Override/{flag=1} flag' "${GEMINI_DIR}/GEMINI.md")"
fi
cp "${REPO_ROOT}/rules/GEMINI_GLOBAL_RULES.md" "${GEMINI_DIR}/GEMINI.md"
if [[ -n "${LOCAL_SUFFIX}" ]]; then
  printf "\n\n%s\n" "${LOCAL_SUFFIX}" >> "${GEMINI_DIR}/GEMINI.md"
fi

echo "[2/4] Syncing standalone skills, rules, assets & plugin.json -> Antigravity plugin"
rm -rf "${PLUGIN_DIR}/skills"
mkdir -p "${PLUGIN_DIR}/assets" "${PLUGIN_DIR}/skills" "${PLUGIN_DIR}/rules"
cp -f "${REPO_ROOT}/plugin.json" "${PLUGIN_DIR}/plugin.json"
cp -f "${REPO_ROOT}/README.md" "${PLUGIN_DIR}/README.md"
cp -aL "${REPO_ROOT}/assets/." "${PLUGIN_DIR}/assets/"
cp -aL "${REPO_ROOT}/skills/." "${PLUGIN_DIR}/skills/"

# Install bundled offline rtk (Rust Token Killer) binary -> ~/.local/bin/rtk
RTK_TGZ="${REPO_ROOT}/tools/rtk/rtk-oss-x86_64-unknown-linux-musl.tar.gz"
if [[ -f "${RTK_TGZ}" ]]; then
  mkdir -p "${HOME}/.local/bin"
  tar -xzf "${RTK_TGZ}" -C "${HOME}/.local/bin"
  chmod +x "${HOME}/.local/bin/rtk" 2>/dev/null || true
  echo "Installed bundled rtk -> ${HOME}/.local/bin/rtk"
fi

for f in "${REPO_ROOT}/rules/"*.md; do
  base="$(basename "$f")"
  [[ "$base" == "GEMINI_GLOBAL_RULES.md" ]] && continue
  dst="${PLUGIN_DIR}/rules/${base}"
  if ! head -n 1 "$f" | grep -q '^---' && [[ -f "$dst" ]] && head -n 1 "$dst" | grep -q '^---'; then
    frontmatter="$(awk 'NR==1 && /^---/{in_fm=1; print; next} in_fm{print; if(/^---/){print ""; exit}}' "$dst")"
    { printf "%s\n" "$frontmatter"; cat "$f"; } > "${dst}.tmp"
    mv "${dst}.tmp" "$dst"
  else
    cp -f "$f" "$dst"
  fi
done

if [[ "${SKIP_MCP}" -eq 1 ]]; then
  echo "[DONE] Skills and rules synced (--skip-mcp)."
  exit 0
fi

echo "[3/4] Checking Node.js & installing bundled REA MCP server"
if ! command -v node >/dev/null 2>&1 || ! command -v npm >/dev/null 2>&1; then
  if command -v pacman >/dev/null 2>&1; then
    sudo pacman -S --needed --noconfirm nodejs npm
  elif command -v apt-get >/dev/null 2>&1; then
    sudo apt-get update && sudo apt-get install -y nodejs npm
  elif command -v dnf >/dev/null 2>&1; then
    sudo dnf install -y nodejs npm
  else
    echo "ERROR: Please install Node.js LTS and npm, then re-run ./setup-linux.sh" >&2
    exit 1
  fi
fi

# Use user-owned npm global prefix so no sudo is required for npm install -g
NPM_GLOBAL="${HOME}/.npm-global"
mkdir -p "${NPM_GLOBAL}"
npm config set prefix "${NPM_GLOBAL}"
export PATH="${NPM_GLOBAL}/bin:${PATH}"

if [[ "${WITH_REA}" -eq 1 ]]; then
  TARBALL="$(ls -1 "${REPO_ROOT}/mcp-servers/rea"/rea-agents-*.tgz 2>/dev/null | sort -V | tail -n 1 || true)"
  if [[ "${LATEST_ONLINE}" -eq 0 && -n "${TARBALL}" ]]; then
    echo "Installing REA MCP server from bundled local package: $(basename "${TARBALL}")"
    npm install -g "${TARBALL}" --offline || npm install -g "${TARBALL}"
  else
    echo "Installing latest rea-agents from npm registry..."
    npm install -g rea-agents@latest
  fi
fi

echo "[4/4] Registering MCP servers in Antigravity"
mkdir -p "$(dirname "${MCP_CFG}")"
if [[ ! -s "${MCP_CFG}" ]]; then
  printf '{"mcpServers":{}}\n' > "${MCP_CFG}"
fi

if [[ "${WITH_REA}" -eq 1 ]]; then
  (cd "${HOME}" && "${NPM_GLOBAL}/bin/rea" setup --client antigravity --skill=false --yes && "${NPM_GLOBAL}/bin/rea" mcp doctor --json)
else
  echo "REA MCP left disabled by default (~1,650 tokens saved). Re-run with --with-rea when needed."
fi

# Register Uberdesigner MCP via mcp-remote (OAuth browser login on first run)
node -e '
const fs = require("fs");
const p = process.argv[1];
const cfg = JSON.parse(fs.readFileSync(p, "utf8"));
cfg.mcpServers = cfg.mcpServers || {};
cfg.mcpServers.uberdesigner = { command: "npx", args: ["-y", "mcp-remote", "https://uberdesigner.ai/api/mcp"] };
fs.writeFileSync(p, JSON.stringify(cfg, null, 2) + "\n", "utf8");
' "${MCP_CFG}"
echo "[DONE] Full self-contained setup complete. Add ${NPM_GLOBAL}/bin to PATH if needed and restart Antigravity."
