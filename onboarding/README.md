# Actual Agent — Client Onboarding Process

## Overview

This guide covers the end-to-end process of onboarding a new client to Actual Agent's AI employee service. By the end, the client has a fully configured AI agent handling their business communications.

## Timeline

| Phase | Duration | Description |
|-------|----------|-------------|
| **Discovery** | Day 1 | Sales call, understand business needs |
| **Setup** | Day 1–2 | Run onboarding script, apply skill pack |
| **Customization** | Day 2–3 | Client provides FAQ, reviews personality |
| **Testing** | Day 3–5 | Internal testing, client approval |
| **Soft Launch** | Day 5–7 | Limited live traffic, monitoring |
| **Go Live** | Day 7+ | Full deployment, ongoing optimization |

**Total: 5–7 business days from signed contract to live agent.**

## Step-by-Step Process

### Phase 1: Discovery & Sales

Before onboarding, gather:
- [ ] Business name and type
- [ ] Owner/manager name and contact info
- [ ] Current phone system setup
- [ ] Primary communication channels (calls, texts, web chat)
- [ ] Business hours and timezone
- [ ] Top 20 questions they get asked
- [ ] Services offered and pricing (if public)
- [ ] Tone preference (formal, casual, etc.)
- [ ] Any existing tools (CRM, calendar, scheduling software)
- [ ] Signed contract and payment method

### Phase 2: Initial Setup

Run the onboarding script:

```bash
cd /path/to/ai-agency/onboarding

./setup-client.sh \
  --name "Client Business Name" \
  --type dental \              # dental, real-estate, insurance, property-management, general
  --phone "+19725551234" \
  --email "owner@business.com" \
  --owner "Dr. Jane Smith" \
  --agent-name "Alex" \        # optional, default: Alex
  --timezone "America/Chicago"  # optional, default: America/Chicago
```

This creates the full workspace at `clients/{client-slug}/` with:
- Pre-configured SOUL.md (personality based on business type)
- SKILLS.md with industry-specific capabilities
- Template FAQ for client to fill in
- Example conversation prompts
- Channel configuration template
- Heartbeat schedule for proactive tasks

### Phase 3: Customization

**You do:**
1. Review SOUL.md — adjust personality to match client's brand voice
2. Configure `config.yaml` — set up actual channel credentials
3. Set up integrations in TOOLS.md — calendar, CRM, etc.

**Client provides:**
1. Completed FAQ document (`data/FAQ.md`)
2. Services list with descriptions and pricing
3. Staff names and roles
4. Insurance accepted / payment methods
5. Any scripts or talking points they currently use
6. Brand voice preferences (review SOUL.md with them)

### Phase 4: Testing

1. **Internal testing** — Run through all prompt scenarios in `prompts/`
2. **Edge case testing** — Try unusual requests, angry callers, emergencies
3. **Client review** — Have client text the agent, review responses together
4. **Adjust** — Fine-tune personality, update FAQ, add missing scenarios

Test checklist:
- [ ] New inquiry / lead capture
- [ ] Appointment booking
- [ ] FAQ question answered correctly
- [ ] After-hours message handled
- [ ] Emergency escalation works
- [ ] Unknown question → graceful fallback
- [ ] Follow-up sequence triggers
- [ ] Daily summary generates correctly

### Phase 5: Soft Launch

1. Route a subset of traffic to the AI agent (e.g., text-only, or after-hours only)
2. Monitor every conversation for the first 48 hours
3. Daily review with client
4. Rapid iteration on any issues

### Phase 6: Go Live

1. Full traffic routing
2. Heartbeat enabled for proactive tasks
3. Weekly check-in with client for first month
4. Monthly optimization review thereafter

## Skill Packs

Pre-built templates for common business types:

| Pack | Directory | Best For |
|------|-----------|----------|
| Dental | `skill-packs/dental/` | Dental offices, orthodontists, oral surgeons |
| Real Estate | `skill-packs/real-estate/` | Brokerages, agents, property sales |
| Insurance | `skill-packs/insurance/` | Independent agents, brokerages |
| Property Mgmt | `skill-packs/property-management/` | PM companies, landlords |
| General | `skill-packs/general/` | Any business type |

Each pack includes SOUL.md, SKILLS.md, FAQ template, and example conversations. The onboarding script automatically applies the matching skill pack.

## File Reference

| File | Purpose | Who Edits |
|------|---------|-----------|
| `SOUL.md` | Agent personality, voice, rules | Us (with client input) |
| `USER.md` | Client account & billing info | Us |
| `AGENTS.md` | Workspace config & behavior rules | Us |
| `SKILLS.md` | What the agent can do | Us |
| `HEARTBEAT.md` | Periodic task schedule | Us |
| `TOOLS.md` | Integration credentials & notes | Us |
| `config.yaml` | OpenClaw channel configuration | Us |
| `data/FAQ.md` | Business FAQ & info | Client (we assist) |
| `data/*.md` | Additional business data | Client |
| `prompts/*.md` | Example conversations | Us |
| `memory/*.md` | Interaction logs (auto-generated) | Agent |

## Pricing Alignment

Ensure the client's plan matches their usage:

| Plan | Monthly | Channels | Features |
|------|---------|----------|----------|
| Starter | $297/mo | 1 channel | Basic Q&A, lead capture |
| Professional | $497/mo | 3 channels | Full AI employee, CRM integration |
| Enterprise | $997/mo | Unlimited | Custom integrations, priority support |

## Troubleshooting

**Agent gives wrong info:** Update `data/FAQ.md` with correct information.

**Agent personality feels off:** Adjust `SOUL.md` — tone, formality level, specific phrases.

**Messages not routing:** Check `config.yaml` channel credentials and webhook URLs.

**Agent not following up:** Verify `HEARTBEAT.md` tasks and check that heartbeat is enabled.

**Client wants a new feature:** Check if it's in the skill pack SKILLS.md. If not, add a new section.

## Questions?

Internal: Check `#ai-agency` channel or ping the team.
Docs: This README + skill pack READMEs have most answers.
