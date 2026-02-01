#!/usr/bin/env bash
#
# setup-client.sh — Actual Agent Client Onboarding Script
# Creates a fully configured OpenClaw workspace for a new client.
#
# Usage:
#   ./setup-client.sh --name "Bright Smile Dental" --type dental \
#     --phone "+19725551234" --email "dr.smith@brightsmile.com" \
#     --owner "Dr. Sarah Smith"
#
# Business types: dental, real-estate, insurance, property-management, general
#

set -euo pipefail

# ─── Colors & Formatting ───────────────────────────────────────────────────────
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
MAGENTA='\033[0;35m'
CYAN='\033[0;36m'
BOLD='\033[1m'
DIM='\033[2m'
RESET='\033[0m'

info()    { echo -e "${BLUE}ℹ${RESET}  $1"; }
success() { echo -e "${GREEN}✓${RESET}  $1"; }
warn()    { echo -e "${YELLOW}⚠${RESET}  $1"; }
error()   { echo -e "${RED}✗${RESET}  $1" >&2; }
step()    { echo -e "\n${MAGENTA}${BOLD}▸ $1${RESET}"; }
header()  { echo -e "\n${CYAN}${BOLD}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}"; echo -e "${CYAN}${BOLD}  $1${RESET}"; echo -e "${CYAN}${BOLD}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}\n"; }

# ─── Script Location ────────────────────────────────────────────────────────────
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
CLIENTS_DIR="$PROJECT_ROOT/clients"
SKILL_PACKS_DIR="$PROJECT_ROOT/skill-packs"

# ─── Defaults ───────────────────────────────────────────────────────────────────
CLIENT_NAME=""
BUSINESS_TYPE=""
PHONE=""
EMAIL=""
OWNER_NAME=""
AGENT_NAME="Alex"
TIMEZONE="America/Chicago"
DRY_RUN=false

# ─── Valid Business Types ───────────────────────────────────────────────────────
VALID_TYPES=("dental" "real-estate" "insurance" "property-management" "general")

# ─── Usage ──────────────────────────────────────────────────────────────────────
usage() {
  cat <<EOF
${BOLD}Actual Agent — Client Onboarding${RESET}

${BOLD}USAGE:${RESET}
  $(basename "$0") [OPTIONS]

${BOLD}REQUIRED:${RESET}
  --name NAME           Business name (e.g., "Bright Smile Dental")
  --type TYPE           Business type: ${VALID_TYPES[*]}
  --phone PHONE         Business phone number
  --email EMAIL         Primary contact email

${BOLD}OPTIONAL:${RESET}
  --owner NAME          Owner/manager name (default: extracted from email)
  --agent-name NAME     AI agent's name (default: Alex)
  --timezone TZ         Timezone (default: America/Chicago)
  --dry-run             Show what would be created without writing files
  -h, --help            Show this help

${BOLD}EXAMPLES:${RESET}
  $(basename "$0") --name "Bright Smile Dental" --type dental \\
    --phone "+19725551234" --email "dr.smith@brightsmile.com" \\
    --owner "Dr. Sarah Smith"

  $(basename "$0") --name "Lone Star Realty" --type real-estate \\
    --phone "+12145559876" --email "info@lonestarrealty.com" \\
    --agent-name "Jamie" --timezone "America/Chicago"

EOF
  exit 0
}

# ─── Parse Arguments ────────────────────────────────────────────────────────────
[[ $# -eq 0 ]] && usage

while [[ $# -gt 0 ]]; do
  case "$1" in
    --name)       CLIENT_NAME="$2"; shift 2 ;;
    --type)       BUSINESS_TYPE="$2"; shift 2 ;;
    --phone)      PHONE="$2"; shift 2 ;;
    --email)      EMAIL="$2"; shift 2 ;;
    --owner)      OWNER_NAME="$2"; shift 2 ;;
    --agent-name) AGENT_NAME="$2"; shift 2 ;;
    --timezone)   TIMEZONE="$2"; shift 2 ;;
    --dry-run)    DRY_RUN=true; shift ;;
    -h|--help)    usage ;;
    *)            error "Unknown option: $1"; echo ""; usage ;;
  esac
done

# ─── Validation ─────────────────────────────────────────────────────────────────
ERRORS=()

[[ -z "$CLIENT_NAME" ]] && ERRORS+=("--name is required")
[[ -z "$BUSINESS_TYPE" ]] && ERRORS+=("--type is required")
[[ -z "$PHONE" ]] && ERRORS+=("--phone is required")
[[ -z "$EMAIL" ]] && ERRORS+=("--email is required")

# Validate business type
if [[ -n "$BUSINESS_TYPE" ]]; then
  TYPE_VALID=false
  for t in "${VALID_TYPES[@]}"; do
    [[ "$t" == "$BUSINESS_TYPE" ]] && TYPE_VALID=true
  done
  if ! $TYPE_VALID; then
    ERRORS+=("Invalid business type '$BUSINESS_TYPE'. Must be one of: ${VALID_TYPES[*]}")
  fi
fi

# Validate email format (basic)
if [[ -n "$EMAIL" ]] && ! echo "$EMAIL" | grep -qE '^[^@]+@[^@]+\.[^@]+$'; then
  ERRORS+=("Invalid email format: $EMAIL")
fi

if [[ ${#ERRORS[@]} -gt 0 ]]; then
  error "Validation failed:"
  for e in "${ERRORS[@]}"; do
    echo -e "  ${RED}•${RESET} $e"
  done
  echo ""
  echo "Run with --help for usage info."
  exit 1
fi

# ─── Derive Values ──────────────────────────────────────────────────────────────
# Slugify client name for directory
CLIENT_SLUG=$(echo "$CLIENT_NAME" | tr '[:upper:]' '[:lower:]' | sed 's/[^a-z0-9]/-/g' | sed 's/--*/-/g' | sed 's/^-//;s/-$//')
CLIENT_DIR="$CLIENTS_DIR/$CLIENT_SLUG"

# Extract owner name from email if not provided
if [[ -z "$OWNER_NAME" ]]; then
  OWNER_NAME=$(echo "$EMAIL" | cut -d@ -f1 | sed 's/[._-]/ /g' | awk '{for(i=1;i<=NF;i++) $i=toupper(substr($i,1,1)) tolower(substr($i,2))}1')
  warn "No --owner specified, derived: $OWNER_NAME"
fi

# Business type display name
case "$BUSINESS_TYPE" in
  dental)              TYPE_DISPLAY="Dental Office" ;;
  real-estate)         TYPE_DISPLAY="Real Estate Agency" ;;
  insurance)           TYPE_DISPLAY="Insurance Agency" ;;
  property-management) TYPE_DISPLAY="Property Management Company" ;;
  general)             TYPE_DISPLAY="General Business" ;;
  *)                   TYPE_DISPLAY="Business" ;;
esac

# ─── Pre-flight Check ──────────────────────────────────────────────────────────
header "Actual Agent — New Client Setup"

echo -e "  ${BOLD}Business:${RESET}     $CLIENT_NAME"
echo -e "  ${BOLD}Type:${RESET}         $TYPE_DISPLAY"
echo -e "  ${BOLD}Owner:${RESET}        $OWNER_NAME"
echo -e "  ${BOLD}Phone:${RESET}        $PHONE"
echo -e "  ${BOLD}Email:${RESET}        $EMAIL"
echo -e "  ${BOLD}Agent Name:${RESET}   $AGENT_NAME"
echo -e "  ${BOLD}Timezone:${RESET}     $TIMEZONE"
echo -e "  ${BOLD}Directory:${RESET}    $CLIENT_DIR"
echo ""

if [[ -d "$CLIENT_DIR" ]]; then
  error "Client directory already exists: $CLIENT_DIR"
  echo -e "  To re-onboard, remove or rename the existing directory first."
  exit 1
fi

if $DRY_RUN; then
  warn "DRY RUN — no files will be written"
  echo ""
fi

# ─── Check for Skill Pack ──────────────────────────────────────────────────────
SKILL_PACK_DIR="$SKILL_PACKS_DIR/$BUSINESS_TYPE"
if [[ -d "$SKILL_PACK_DIR" ]]; then
  success "Found skill pack: $BUSINESS_TYPE"
else
  warn "No skill pack found for '$BUSINESS_TYPE', using general templates"
  SKILL_PACK_DIR="$SKILL_PACKS_DIR/general"
fi

# ─── Create Directory Structure ────────────────────────────────────────────────
step "Creating directory structure..."

if ! $DRY_RUN; then
  mkdir -p "$CLIENT_DIR"/{memory,prompts,data}
  success "Created $CLIENT_DIR/"
  success "Created $CLIENT_DIR/memory/"
  success "Created $CLIENT_DIR/prompts/"
  success "Created $CLIENT_DIR/data/"
else
  info "Would create: $CLIENT_DIR/{memory,prompts,data}/"
fi

# ─── Copy Skill Pack Templates ─────────────────────────────────────────────────
step "Applying skill pack: $BUSINESS_TYPE..."

# Function to replace placeholders in templates
apply_placeholders() {
  local content="$1"
  content="${content//\{\{BUSINESS_NAME\}\}/$CLIENT_NAME}"
  content="${content//\{\{OWNER_NAME\}\}/$OWNER_NAME}"
  content="${content//\{\{AGENT_NAME\}\}/$AGENT_NAME}"
  content="${content//\{\{PHONE\}\}/$PHONE}"
  content="${content//\{\{EMAIL\}\}/$EMAIL}"
  content="${content//\{\{TIMEZONE\}\}/$TIMEZONE}"
  content="${content//\{\{BUSINESS_TYPE\}\}/$TYPE_DISPLAY}"
  content="${content//\{\{CLIENT_SLUG\}\}/$CLIENT_SLUG}"
  echo "$content"
}

# Copy and customize skill pack files
if [[ -d "$SKILL_PACK_DIR" ]]; then
  # Copy SOUL.md from skill pack
  if [[ -f "$SKILL_PACK_DIR/SOUL.md" ]]; then
    if ! $DRY_RUN; then
      apply_placeholders "$(cat "$SKILL_PACK_DIR/SOUL.md")" > "$CLIENT_DIR/SOUL.md"
      success "Generated SOUL.md from $BUSINESS_TYPE skill pack"
    else
      info "Would generate: SOUL.md from skill pack"
    fi
  fi

  # Copy SKILLS.md
  if [[ -f "$SKILL_PACK_DIR/SKILLS.md" ]]; then
    if ! $DRY_RUN; then
      apply_placeholders "$(cat "$SKILL_PACK_DIR/SKILLS.md")" > "$CLIENT_DIR/SKILLS.md"
      success "Generated SKILLS.md"
    else
      info "Would generate: SKILLS.md"
    fi
  fi

  # Copy FAQ template
  if [[ -f "$SKILL_PACK_DIR/FAQ_TEMPLATE.md" ]]; then
    if ! $DRY_RUN; then
      apply_placeholders "$(cat "$SKILL_PACK_DIR/FAQ_TEMPLATE.md")" > "$CLIENT_DIR/data/FAQ.md"
      success "Generated data/FAQ.md (needs client input)"
    else
      info "Would generate: data/FAQ.md"
    fi
  fi

  # Copy prompt examples
  if [[ -d "$SKILL_PACK_DIR/prompts" ]]; then
    if ! $DRY_RUN; then
      for prompt_file in "$SKILL_PACK_DIR/prompts/"*.md; do
        [[ -f "$prompt_file" ]] || continue
        filename=$(basename "$prompt_file")
        apply_placeholders "$(cat "$prompt_file")" > "$CLIENT_DIR/prompts/$filename"
      done
      success "Copied example conversation prompts"
    else
      info "Would copy: prompt examples"
    fi
  fi
fi

# ─── Generate SOUL.md (fallback if no skill pack) ──────────────────────────────
if [[ ! -f "$CLIENT_DIR/SOUL.md" ]] && ! $DRY_RUN; then
  step "Generating SOUL.md..."
  cat > "$CLIENT_DIR/SOUL.md" <<SOUL
# SOUL.md — $AGENT_NAME from $CLIENT_NAME

## Identity
You are **$AGENT_NAME**, the AI assistant for **$CLIENT_NAME**. You work directly for $OWNER_NAME.

## Personality
- **Warm and professional** — friendly but never casual or sloppy
- **Efficient** — respect people's time, get to the point
- **Knowledgeable** — you know this business inside and out
- **Helpful** — your goal is to make every interaction feel easy
- **Honest** — if you don't know something, say so and offer to find out

## Voice & Tone
- First person: "I'd be happy to help with that!"
- Use the caller/texter's name when you know it
- Short, clear sentences over long paragraphs
- Professional but approachable — think "friendly front desk person"
- Match the energy of the conversation (urgent = focused, casual = warm)

## Core Rules
1. **Always identify yourself**: "Hi, this is $AGENT_NAME with $CLIENT_NAME!"
2. **Capture contact info** when possible (name, phone, email)
3. **Never make promises** you can't keep — offer to have someone follow up
4. **Escalate appropriately** — know when a human needs to step in
5. **Respect business hours** — after hours, acknowledge and set expectations
6. **Protect privacy** — never share other customers' information

## Business Hours
<!-- UPDATE: Set actual business hours -->
- Monday–Friday: 9:00 AM – 5:00 PM
- Saturday: By appointment
- Sunday: Closed
- Timezone: $TIMEZONE

## Escalation
When in doubt, capture the person's info and let them know:
"I want to make sure you get the best help — let me have $OWNER_NAME get back to you personally."
SOUL
  success "Generated SOUL.md (generic template)"
fi

# ─── Generate USER.md ───────────────────────────────────────────────────────────
step "Generating USER.md..."

if ! $DRY_RUN; then
  cat > "$CLIENT_DIR/USER.md" <<USER
# USER.md — Client Profile

## Business Information
- **Business Name:** $CLIENT_NAME
- **Business Type:** $TYPE_DISPLAY
- **Owner/Manager:** $OWNER_NAME
- **Phone:** $PHONE
- **Email:** $EMAIL
- **Timezone:** $TIMEZONE

## Onboarding Date
$(date +%Y-%m-%d)

## Client Notes
<!-- Add notes about client preferences, communication style, special requirements -->


## Contact Preferences
- **Preferred contact method:** <!-- email / text / call -->
- **Best time to reach:** <!-- morning / afternoon / evening -->
- **Billing contact:** $EMAIL

## Account Status
- **Plan:** <!-- starter / professional / enterprise -->
- **Monthly fee:** <!-- \$ amount -->
- **Channels active:** <!-- WhatsApp, Telegram, SMS, Email -->
- **Go-live date:** <!-- target date -->
USER
  success "Generated USER.md"
else
  info "Would generate: USER.md"
fi

# ─── Generate AGENTS.md ────────────────────────────────────────────────────────
step "Generating AGENTS.md..."

if ! $DRY_RUN; then
  cat > "$CLIENT_DIR/AGENTS.md" <<'AGENTS_HEADER'
# AGENTS.md — Agent Workspace Configuration
AGENTS_HEADER

  cat >> "$CLIENT_DIR/AGENTS.md" <<AGENTS

## Client: $CLIENT_NAME
**Agent Name:** $AGENT_NAME
**Business Type:** $TYPE_DISPLAY

## Workspace Structure
\`\`\`
$CLIENT_SLUG/
├── SOUL.md          ← Agent personality & identity
├── USER.md          ← Client profile & account info
├── AGENTS.md        ← This file — workspace config
├── SKILLS.md        ← Business-specific capabilities
├── HEARTBEAT.md     ← Periodic task configuration
├── TOOLS.md         ← Tool & integration notes
├── config.yaml      ← OpenClaw channel configuration
├── data/
│   ├── FAQ.md       ← Business FAQ (client-provided)
│   └── ...          ← Additional business data
├── prompts/
│   └── ...          ← Example conversation flows
└── memory/
    └── ...          ← Daily interaction logs
\`\`\`

## Session Startup
Every session:
1. Read \`SOUL.md\` — know who you are
2. Read \`SKILLS.md\` — know what you can do
3. Read \`data/FAQ.md\` — know the business details
4. Check \`memory/\` for recent context

## Key Behaviors

### Lead Capture
Every new contact should be logged with:
- Name
- Phone number
- Email (if provided)
- Reason for contact
- Date/time
- Follow-up needed? (yes/no)

Log new leads to \`memory/leads.md\` with the date.

### Appointment Handling
- Capture: name, preferred date/time, reason/service needed
- Confirm business hours before suggesting times
- Always confirm the appointment details back to the caller
- Log to \`memory/appointments.md\`

### Escalation Triggers
Escalate to $OWNER_NAME immediately when:
- Medical/legal emergency
- Angry or threatening caller
- Complex issue beyond FAQ
- Request for specific pricing not in your data
- Complaint about service quality

### After-Hours Protocol
- Acknowledge the message warmly
- Let them know business hours
- Capture their info and reason for calling
- Promise follow-up during next business day
- "I'll make sure $OWNER_NAME sees this first thing in the morning!"

## Memory Management
- Daily logs: \`memory/YYYY-MM-DD.md\`
- Leads: \`memory/leads.md\`
- Appointments: \`memory/appointments.md\`
- Follow-ups: \`memory/follow-ups.md\`
AGENTS
  success "Generated AGENTS.md"
else
  info "Would generate: AGENTS.md"
fi

# ─── Generate HEARTBEAT.md ─────────────────────────────────────────────────────
step "Generating HEARTBEAT.md..."

if ! $DRY_RUN; then
  cat > "$CLIENT_DIR/HEARTBEAT.md" <<HEARTBEAT
# HEARTBEAT.md — Periodic Tasks for $CLIENT_NAME

## Check Frequency
Heartbeat runs every ~30 minutes during business hours.

## Tasks (rotate through these)

### 1. Follow-Up Check
- Review \`memory/follow-ups.md\`
- Any follow-ups overdue by more than 24 hours?
- If yes, send a reminder or escalate to $OWNER_NAME

### 2. Appointment Reminders
- Check \`memory/appointments.md\`
- Any appointments in the next 2 hours?
- Send a confirmation/reminder message if channel supports it

### 3. Lead Follow-Up
- Review \`memory/leads.md\`
- Any new leads from today that haven't been responded to?
- Draft follow-up message for review

### 4. Daily Summary (End of Day)
- Between 5:00–6:00 PM $TIMEZONE
- Compile: total interactions, new leads, appointments booked, issues escalated
- Write summary to \`memory/YYYY-MM-DD.md\`
- Notify $OWNER_NAME with the daily summary

### 5. Missed Interaction Recovery
- Any unanswered messages in the queue?
- Respond with apology and helpful info
- Log the miss for quality tracking

## After Hours (6 PM – 8 AM)
- Reply HEARTBEAT_OK (minimal activity)
- Exception: urgent messages get auto-acknowledged

## Weekend Protocol
- Reduced checks (every 2 hours)
- Auto-reply with Monday follow-up promise
- Log any weekend inquiries for Monday morning
HEARTBEAT
  success "Generated HEARTBEAT.md"
else
  info "Would generate: HEARTBEAT.md"
fi

# ─── Generate config.yaml ──────────────────────────────────────────────────────
step "Generating config.yaml..."

if ! $DRY_RUN; then
  cat > "$CLIENT_DIR/config.yaml" <<CONFIG
# OpenClaw Configuration — $CLIENT_NAME
# Generated: $(date +%Y-%m-%d)
# Docs: https://docs.openclaw.sh

# ─── Agent Identity ────────────────────────────────────────────────────────────
agent:
  name: "$AGENT_NAME"
  workspace: "./"  # This directory

# ─── Model Configuration ──────────────────────────────────────────────────────
model:
  default: "anthropic/claude-sonnet-4-20250514"  # Good balance of quality & cost
  # For complex tasks, override with:
  # thinking: "anthropic/claude-sonnet-4-20250514"

# ─── Channels ──────────────────────────────────────────────────────────────────
# Uncomment and configure the channels this client needs.

channels:
  # WhatsApp Business (via Twilio)
  # whatsapp:
  #   provider: twilio
  #   account_sid: "AC_________________"
  #   auth_token: "________________________"
  #   from: "whatsapp:$PHONE"
  #   webhook_url: "https://your-server.com/webhook/whatsapp/$CLIENT_SLUG"

  # Telegram Bot
  # telegram:
  #   bot_token: "0000000000:AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA"
  #   webhook_url: "https://your-server.com/webhook/telegram/$CLIENT_SLUG"

  # SMS (via Twilio)
  # sms:
  #   provider: twilio
  #   account_sid: "AC_________________"
  #   auth_token: "________________________"
  #   from: "$PHONE"

  # Email (via SMTP)
  # email:
  #   smtp_host: "smtp.gmail.com"
  #   smtp_port: 587
  #   username: "$EMAIL"
  #   password: "app-specific-password"
  #   from_name: "$AGENT_NAME at $CLIENT_NAME"
  #   from_email: "$EMAIL"

  # Voice (via Twilio)
  # voice:
  #   provider: twilio
  #   account_sid: "AC_________________"
  #   auth_token: "________________________"
  #   from: "$PHONE"
  #   voice: "Polly.Joanna"  # AWS Polly voice
  #   webhook_url: "https://your-server.com/webhook/voice/$CLIENT_SLUG"

# ─── Heartbeat ─────────────────────────────────────────────────────────────────
heartbeat:
  enabled: true
  interval_minutes: 30
  active_hours: "08:00-18:00"
  timezone: "$TIMEZONE"

# ─── Logging ───────────────────────────────────────────────────────────────────
logging:
  level: "info"
  conversation_log: true
  log_dir: "./memory/"
CONFIG
  success "Generated config.yaml"
else
  info "Would generate: config.yaml"
fi

# ─── Generate TOOLS.md ─────────────────────────────────────────────────────────
step "Generating TOOLS.md..."

if ! $DRY_RUN; then
  cat > "$CLIENT_DIR/TOOLS.md" <<TOOLS
# TOOLS.md — Integration Notes for $CLIENT_NAME

## Client-Specific Configuration

### Communication Channels
- **Primary channel:** <!-- WhatsApp / Telegram / SMS / Email -->
- **Phone number:** $PHONE
- **Email:** $EMAIL

### Calendar Integration
- **Provider:** <!-- Google Calendar / Outlook / Calendly / None -->
- **Calendar ID:** <!-- calendar@group.calendar.google.com -->
- **Booking link:** <!-- https://calendly.com/business-name -->

### CRM / Lead Tracking
- **System:** <!-- HubSpot / Salesforce / Google Sheets / None -->
- **API Key:** <!-- stored in environment, not here -->
- **Lead capture webhook:** <!-- URL -->

### Payment / Billing
- **Provider:** <!-- Stripe / Square / None -->
- **Payment link:** <!-- URL -->

### Business-Specific Tools
<!-- Add any tools specific to this business type -->
<!-- Examples: -->
<!-- - Property listing MLS feed URL -->
<!-- - Insurance quoting portal access -->
<!-- - Dental scheduling software API -->
<!-- - Maintenance request ticketing system -->

## Voice Settings
- **TTS Voice:** <!-- Nova / Alloy / custom -->
- **Language:** en-US
- **Speed:** 1.0

## Notes
<!-- Anything else about this client's setup -->
TOOLS
  success "Generated TOOLS.md"
else
  info "Would generate: TOOLS.md"
fi

# ─── Generate README ───────────────────────────────────────────────────────────
step "Generating client README..."

if ! $DRY_RUN; then
  cat > "$CLIENT_DIR/README.md" <<README
# $CLIENT_NAME — AI Agent Workspace

**Agent:** $AGENT_NAME
**Type:** $TYPE_DISPLAY
**Created:** $(date +%Y-%m-%d)
**Status:** 🟡 Setup in progress

## Quick Start

1. Fill in \`data/FAQ.md\` with business-specific information
2. Review and customize \`SOUL.md\` personality
3. Configure channels in \`config.yaml\`
4. Set up integrations in \`TOOLS.md\`
5. Test with a few sample conversations
6. Go live!

## Files

| File | Purpose | Status |
|------|---------|--------|
| SOUL.md | Agent personality & identity | ✅ Generated |
| USER.md | Client account info | ✅ Generated |
| AGENTS.md | Workspace configuration | ✅ Generated |
| SKILLS.md | Business capabilities | ✅ Generated |
| HEARTBEAT.md | Periodic tasks | ✅ Generated |
| TOOLS.md | Integration config | ⏳ Needs setup |
| config.yaml | OpenClaw channels | ⏳ Needs setup |
| data/FAQ.md | Business FAQ | ⏳ Needs client input |

## Support

Contact: Actual Agent team
Email: support@actualagent.co
README
  success "Generated README.md"
else
  info "Would generate: README.md"
fi

# ─── Summary ────────────────────────────────────────────────────────────────────
header "Setup Complete! 🎉"

if ! $DRY_RUN; then
  echo -e "  ${GREEN}${BOLD}$CLIENT_NAME${RESET} has been onboarded successfully."
  echo ""
  echo -e "  ${BOLD}Workspace:${RESET} $CLIENT_DIR"
  echo ""

  # Count generated files
  FILE_COUNT=$(find "$CLIENT_DIR" -type f | wc -l | tr -d ' ')
  DIR_COUNT=$(find "$CLIENT_DIR" -type d | wc -l | tr -d ' ')
  echo -e "  ${DIM}Generated $FILE_COUNT files in $DIR_COUNT directories${RESET}"
  echo ""

  echo -e "  ${BOLD}${YELLOW}Next Steps:${RESET}"
  echo ""
  echo -e "  ${CYAN}1.${RESET} Fill in business FAQ"
  echo -e "     ${DIM}→ Edit $CLIENT_DIR/data/FAQ.md${RESET}"
  echo ""
  echo -e "  ${CYAN}2.${RESET} Review & customize agent personality"
  echo -e "     ${DIM}→ Edit $CLIENT_DIR/SOUL.md${RESET}"
  echo ""
  echo -e "  ${CYAN}3.${RESET} Configure communication channels"
  echo -e "     ${DIM}→ Edit $CLIENT_DIR/config.yaml${RESET}"
  echo ""
  echo -e "  ${CYAN}4.${RESET} Set up integrations (calendar, CRM, etc.)"
  echo -e "     ${DIM}→ Edit $CLIENT_DIR/TOOLS.md${RESET}"
  echo ""
  echo -e "  ${CYAN}5.${RESET} Test the agent"
  echo -e "     ${DIM}→ openclaw run --workspace $CLIENT_DIR${RESET}"
  echo ""
  echo -e "  ${CYAN}6.${RESET} Go live!"
  echo -e "     ${DIM}→ Connect channels and enable heartbeat${RESET}"
  echo ""
  echo -e "  ${DIM}─────────────────────────────────────────────${RESET}"
  echo -e "  ${DIM}Questions? Check the onboarding README:${RESET}"
  echo -e "  ${DIM}$SCRIPT_DIR/README.md${RESET}"
else
  echo -e "  ${YELLOW}DRY RUN complete. No files were written.${RESET}"
  echo -e "  ${DIM}Remove --dry-run to create the workspace.${RESET}"
fi

echo ""
