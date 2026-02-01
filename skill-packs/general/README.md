# General Skill Pack

The universal AI business assistant template. Works for any industry — customize it for your client in under an hour.

## What's Included

| File | Purpose |
|------|---------|
| `SOUL.md` | Core personality and behavior template with placeholders |
| `SKILLS.md` | 7 core skills: lead capture, appointment booking, FAQ handling, follow-up sequences, hours/location, complaint handling, after-hours triage |
| `FAQ_TEMPLATE.md` | Plug-and-fill Q&A template covering hours, services, pricing, insurance, policies, and more |
| `prompts/01-lead-capture.md` | Example conversation showing natural lead capture flow |
| `prompts/02-appointment-booking.md` | Example conversation showing appointment booking with objection handling |

## How to Use

### For New Client Setup:

1. **Copy this folder** to a new client directory
2. **Fill in SOUL.md** — Replace all `{{PLACEHOLDER}}` values with client info
3. **Fill in FAQ_TEMPLATE.md** — Work through each section with the client
4. **Review SKILLS.md** — Enable/disable skills as needed, customize timing and messaging
5. **Layer an industry pack** — Copy relevant skills from `skill-packs/dental/`, `skill-packs/real-estate/`, etc.
6. **Test with prompts** — Use the example conversations to verify behavior

### Placeholders to Replace:

- `{{BUSINESS_NAME}}` — The business name
- `{{OWNER_NAME}}` — Owner or primary contact name
- `{{INDUSTRY}}` — Business type
- `{{ADDRESS}}` — Physical address
- `{{PHONE}}` — Business phone number
- `{{HOURS}}` — Operating hours
- `{{WEBSITE}}` — Website URL
- `{{SERVICE_LIST}}` — List of services offered
- Plus all FAQ-specific placeholders in `FAQ_TEMPLATE.md`

## Skills Overview

1. **Lead Capture** — Collect name, phone, email, interest, and source naturally during conversation
2. **Appointment Booking** — Schedule visits with full confirmation and reminder setup
3. **FAQ Handling** — Answer common questions from the knowledge base
4. **Follow-Up Sequences** — Automated text/email cadences for leads, reminders, no-shows, and post-visit
5. **Business Hours & Location** — Handle "when are you open" and "where are you" queries including after-hours
6. **Complaint Handling** — De-escalate, document, and route to the business owner
7. **After-Hours & Emergency Triage** — Appropriate responses outside business hours

## Customization Tips

- The general pack is designed to be **layered with industry packs** — general handles the basics, industry packs add specialized knowledge
- Follow-up timing in SKILLS.md can be adjusted per client preference
- FAQ_TEMPLATE.md sections can be removed if not applicable
- Add custom prompts to `prompts/` for industry-specific scenarios
