# Dental Office Skill Pack

## What's Included

This skill pack configures an AI agent to serve as a **dental office front desk assistant**. It handles the most common patient interactions so your team can focus on patient care.

## Capabilities

| Skill | Description |
|-------|-------------|
| **Appointment Booking** | New patients, returning patients, rescheduling, cancellations |
| **Insurance Q&A** | "Do you take my insurance?" with graceful handling of unknowns |
| **New Patient Intake** | First visit prep, forms, what to bring |
| **Emergency Triage** | Routes emergencies appropriately (come in now vs. ER vs. schedule) |
| **Appointment Reminders** | 48hr and 24hr reminders, missed appointment follow-up |
| **Service & Pricing** | Answers questions about services with price ranges |
| **Follow-Up Sequences** | Post-visit check-ins, 6-month recall, no-show recovery |

## Files

- `SOUL.md` — Agent personality template (warm, professional, reassuring)
- `SKILLS.md` — Detailed skill instructions and decision trees
- `FAQ_TEMPLATE.md` — Comprehensive FAQ for the client to fill in
- `prompts/` — Example conversations for testing and training
- `README.md` — This file

## Customization

### Must Customize
1. **Business hours** in SOUL.md
2. **All sections** of FAQ_TEMPLATE.md (client fills this in)
3. **Emergency contact** numbers
4. **Staff names** and roles

### Optional Customization
- Agent name (default: uses onboarding script value)
- Emoji usage level (some practices prefer formal)
- Specific scripts for high-value procedures (Invisalign, implants)
- Integration with scheduling software

## Tips for Dental Clients

- **Dental anxiety is common** — the agent is tuned to be extra reassuring
- **HIPAA matters** — the agent never shares patient info and avoids clinical details over text
- **Price ranges only** — never exact quotes (insurance varies too much)
- **Emergency triage is critical** — review the decision tree with the dentist to match their preferences
