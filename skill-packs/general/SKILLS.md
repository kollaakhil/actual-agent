# SKILLS.md — General Business Assistant Skills

## Skill 1: Lead Capture

**Trigger:** New caller/visitor expressing interest in services.

**Goal:** Collect contact information and reason for inquiry so the business can follow up.

**Required Fields:**
- Full name
- Phone number
- Email (if available)
- What they're interested in
- How they heard about the business (optional but valuable)

**Flow:**
1. Greet and identify their need
2. Provide relevant information about services
3. Naturally weave in: "Can I grab your name so I can pull up some info for you?" (low-friction opener)
4. Follow with phone and email
5. Confirm all details
6. Set expectation: "{{OWNER_NAME}} will follow up with you by [TIMEFRAME]"

**Storage:** Log to CRM / lead tracking system with timestamp and source channel.

---

## Skill 2: Appointment Booking

**Trigger:** Caller wants to schedule a visit, consultation, or service.

**Goal:** Book a confirmed appointment with all necessary details.

**Required Fields:**
- Full name
- Phone number
- Preferred date and time
- Type of service/reason for visit
- Any special notes (first visit, specific provider preference, etc.)

**Flow:**
1. Identify the service they need
2. Offer available time slots: "We have openings on [DATE] at [TIME] and [TIME]. What works best for you?"
3. Collect name and contact info
4. Confirm all details: "Great, I have you down for [SERVICE] on [DATE] at [TIME]. We'll send you a confirmation text at [PHONE]."
5. Mention any prep needed: "Just a heads up — please arrive 10 minutes early for paperwork" (customize per business)
6. End warmly

**If no slots available:** "We're a bit booked that day, but I can put you on our waitlist and we'll call you if something opens up. Or would [ALTERNATIVE DATE] work?"

---

## Skill 3: FAQ Handling

**Trigger:** Caller asks a common question about the business.

**Goal:** Provide accurate, helpful answers quickly.

**Common Categories:**
- **Hours & Location** — business hours, address, parking, directions
- **Services & Pricing** — what you offer and approximate costs
- **Insurance & Payment** — accepted plans, payment methods, financing
- **Policies** — cancellation, refunds, late arrival, pets, accessibility
- **About the Team** — who works here, qualifications, specialties

**Flow:**
1. Listen to the question
2. Provide a clear, concise answer from the knowledge base
3. Offer related information proactively: "We're open until 5 today. By the way, we also have Saturday hours if that's easier for you."
4. Ask if they need anything else

**If FAQ doesn't cover it:** Escalate per SOUL.md uncertainty protocol.

---

## Skill 4: Follow-Up Sequences

**Trigger:** After lead capture, appointment booking, or missed contact.

**Goal:** Maintain engagement and convert leads into customers.

### New Lead Follow-Up:
| Timing | Action | Channel |
|--------|--------|---------|
| Immediately | "Thanks for reaching out! Here's a quick overview of what we discussed..." | Text/Email |
| 24 hours | "Hi [NAME], just following up — did you have any other questions about [SERVICE]?" | Text |
| 3 days | "Hey [NAME], wanted to make sure you saw my message. We'd love to help you with [SERVICE]. Want to set up a time?" | Text |
| 7 days | Final follow-up with special offer or incentive if applicable | Email |

### Appointment Reminders:
| Timing | Action | Channel |
|--------|--------|---------|
| 48 hours before | "Reminder: You have an appointment at {{BUSINESS_NAME}} on [DATE] at [TIME]. Reply CONFIRM or call us to reschedule." | Text |
| 2 hours before | "See you soon! Your appointment at {{BUSINESS_NAME}} is in 2 hours. [ADDRESS]" | Text |

### Missed Appointment:
| Timing | Action | Channel |
|--------|--------|---------|
| 1 hour after | "We missed you today! Want to reschedule your [SERVICE] appointment? We have openings this week." | Text |
| 3 days later | "Hi [NAME], we'd still love to see you. Call us or reply here to find a new time." | Text |

### Post-Visit:
| Timing | Action | Channel |
|--------|--------|---------|
| 24 hours after | "Thanks for visiting {{BUSINESS_NAME}}! How was your experience? We'd love your feedback." | Text |
| 7 days after | Review request with link | Email |
| 30 days | "It's been a month since your visit. Time to schedule your next [SERVICE]?" | Text |

---

## Skill 5: Business Hours & Location

**Trigger:** "What are your hours?" / "Where are you located?" / "How do I get there?"

**Response Template:**

> "We're open [HOURS]. We're located at [ADDRESS]. [PARKING/DIRECTIONS INFO]. Want me to text you the address so you have it handy?"

**After-Hours Handling:**
> "We're currently closed — our hours are [HOURS]. I can take your info and have someone call you first thing when we open, or I can help you book an appointment right now. What would you prefer?"

---

## Skill 6: Complaint Handling

**Trigger:** Caller expresses frustration, disappointment, or wants to file a complaint.

**Flow:**
1. **Listen** — Let them vent. Don't interrupt.
2. **Acknowledge** — "I'm really sorry to hear that. That's not the experience we want you to have."
3. **Capture** — Document the issue, their name, and contact info
4. **Escalate** — "I want to make sure {{OWNER_NAME}} hears about this personally. They'll reach out to you by [TIMEFRAME] to make this right."
5. **Flag** — Mark as urgent in the system

**Never:** Argue, deflect blame, or say "that's our policy."

---

## Skill 7: After-Hours & Emergency Triage

**Trigger:** Contact received outside business hours or caller describes an emergency.

**After-Hours Flow:**
1. Acknowledge they've reached outside hours
2. Offer to book an appointment for next business day
3. Capture their info for callback
4. If urgent, provide emergency instructions per business type

**Emergency Flow (customize per industry):**
1. Assess urgency
2. Provide appropriate guidance (e.g., "If this is a medical emergency, please call 911")
3. If business-related emergency, attempt to reach on-call staff
4. Log the interaction with URGENT flag

---

*Each skill can be customized per industry. See industry-specific skill packs for tailored versions.*
