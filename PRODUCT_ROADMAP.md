# Actual Agent — Product Roadmap

## Phase 1: Agent Product (Current)
- [x] Landing page (live at kollaakhil.github.io/actualagent)
- [x] Business plan & outreach templates
- [x] 30-lead prospect list (Frisco/Collin County)
- [x] Client onboarding script
- [x] 5 business skill packs (real estate, dental, insurance, PM, general)
- [ ] Demo instance (Bright Smile Dental) — building now
- [ ] Sales demo script & pitch deck — building now
- [ ] Security audit & hardening
- [ ] Full product validation & testing

## Phase 2: Unified Platform (Next)
- [ ] Client dashboard (web app)
- [ ] Stripe integration for billing ($497/$997/$2497 tiers)
- [ ] Usage analytics (conversations, appointments, leads captured)
- [ ] Client self-serve onboarding
- [ ] Automated provisioning of new OpenClaw instances
- [ ] Admin panel for managing all clients

## Phase 3: Scale
- [ ] White-label option (clients can rebrand)
- [ ] API marketplace for custom integrations
- [ ] Referral program
- [ ] Multi-language support

## Security Requirements (TOP PRIORITY)
- Client data isolation — zero cross-client leakage
- API key encryption at rest
- Auth on every endpoint
- Conversation logs stay with client only
- No PII in logs/analytics
- Prompt injection protection
- Rate limiting
- Audit logging
- SOC 2 readiness (future)

## Notes
- Stripe for all payments
- Platform approach, not just services
- 48-hour client launch target
