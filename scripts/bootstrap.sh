#!/usr/bin/env bash
# =============================================================================
# bootstrap.sh — Interactive new-profile wizard
#
# Walks you through:
#   1. Picking an archetype
#   2. Naming the profile
#   3. Providing required env vars (writes a .env file in the profile root)
#   4. Rendering openclaw.json + copying IDENTITY.md
#   5. Listing the skills the archetype recommends
# =============================================================================
set -euo pipefail

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
BOLD='\033[1m'
NC='\033[0m'

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_DIR"

echo -e "${BOLD}${CYAN}"
echo "  ╔═══════════════════════════════════════════╗"
echo "  ║   OpenClaw Profile — Bootstrap            ║"
echo "  ╚═══════════════════════════════════════════╝"
echo -e "${NC}"

# ── Pick archetype ────────────────────────────────────────────────────────────
echo -e "${BOLD}Available archetypes:${NC}"
i=0
declare -a ARCHETYPES
for d in profiles/*/; do
    name=$(basename "$d")
    [[ "$name" == "_shared" ]] && continue
    i=$((i+1))
    ARCHETYPES+=("$name")
    printf "  %2d. %s\n" "$i" "$name"
done
echo ""
read -rp "Pick a number: " CHOICE
if [[ ! "$CHOICE" =~ ^[0-9]+$ ]] || (( CHOICE < 1 || CHOICE > ${#ARCHETYPES[@]} )); then
    echo "Invalid choice" >&2
    exit 1
fi
ARCHETYPE="${ARCHETYPES[$((CHOICE-1))]}"
echo -e "  ${GREEN}✔${NC} Selected: ${ARCHETYPE}"

# ── Profile name ──────────────────────────────────────────────────────────────
read -rp "Profile name (lowercase, no spaces) [${ARCHETYPE}]: " PROFILE
PROFILE="${PROFILE:-$ARCHETYPE}"
PROFILE_DIR="$HOME/.openclaw-${PROFILE}"

if [[ -d "$PROFILE_DIR" ]]; then
    echo -e "  ${YELLOW}⚠${NC} ${PROFILE_DIR} already exists"
    read -rp "  Continue and overwrite IDENTITY.md + openclaw.json? [y/N] " OVERWRITE
    [[ ! "$OVERWRITE" =~ ^[Yy] ]] && { echo "Aborted"; exit 0; }
fi

# ── Env vars ──────────────────────────────────────────────────────────────────
echo ""
echo -e "${BOLD}Required environment variables:${NC}"
echo "  (leave blank to skip — you can set these later in ${PROFILE_DIR}/.env)"
echo ""

declare -A ENV_VARS=(
    [OPENCLAW_GATEWAY_PORT]="Local port for this agent (e.g. 18790)"
    [OPENCLAW_GATEWAY_TOKEN]="Auto-generated if blank"
    [TELEGRAM_BOT_TOKEN]="From @BotFather"
    [OWNER_TG_USER_ID]="Your Telegram numeric user ID"
)

declare -A VALUES
for var in OPENCLAW_GATEWAY_PORT OPENCLAW_GATEWAY_TOKEN TELEGRAM_BOT_TOKEN OWNER_TG_USER_ID; do
    read -rp "  ${var} (${ENV_VARS[$var]}): " val
    VALUES[$var]="$val"
done

if [[ -z "${VALUES[OPENCLAW_GATEWAY_TOKEN]}" ]]; then
    VALUES[OPENCLAW_GATEWAY_TOKEN]=$(openssl rand -hex 24)
    echo -e "  ${GREEN}✔${NC} Generated gateway token"
fi

# ── Write .env ────────────────────────────────────────────────────────────────
mkdir -p "$PROFILE_DIR/workspace"
{
    for var in "${!VALUES[@]}"; do
        echo "${var}=${VALUES[$var]}"
    done
} > "$PROFILE_DIR/.env"
chmod 600 "$PROFILE_DIR/.env"
echo -e "  ${GREEN}✔${NC} Wrote ${PROFILE_DIR}/.env (chmod 600)"

# ── Render config ─────────────────────────────────────────────────────────────
TEMPLATE="profiles/${ARCHETYPE}/openclaw.json.template"
if [[ ! -f "$TEMPLATE" ]]; then
    TEMPLATE="profiles/_shared/openclaw.json.template"
fi

(cd "$PROFILE_DIR" && "${REPO_DIR}/scripts/render-config.sh" "${REPO_DIR}/${TEMPLATE}") \
    > "$PROFILE_DIR/openclaw.json"
echo -e "  ${GREEN}✔${NC} Rendered openclaw.json"

# ── Copy IDENTITY ─────────────────────────────────────────────────────────────
cp "profiles/${ARCHETYPE}/IDENTITY.md" "$PROFILE_DIR/workspace/IDENTITY.md"
echo -e "  ${GREEN}✔${NC} Copied IDENTITY.md to workspace"

# ── Show skills ───────────────────────────────────────────────────────────────
SKILLS_FILE="profiles/${ARCHETYPE}/skills.txt"
if [[ -f "$SKILLS_FILE" ]]; then
    echo ""
    echo -e "${BOLD}Recommended skills for this archetype:${NC}"
    while read -r skill; do
        [[ -z "$skill" || "$skill" =~ ^# ]] && continue
        echo "  - ${skill}"
    done < "$SKILLS_FILE"
    echo ""
    echo "  Install with:"
    echo "    openclaw skills install <skill-name> --profile ${PROFILE}"
fi

echo ""
echo -e "${BOLD}${GREEN}Done.${NC}"
echo ""
echo "  Profile:     ${PROFILE_DIR}"
echo "  Next steps:"
echo "    1. Open ${PROFILE_DIR}/workspace/IDENTITY.md and fill in the blanks"
echo "    2. Install your chosen skills"
echo "    3. Start the gateway: openclaw --profile ${PROFILE}"
echo ""
