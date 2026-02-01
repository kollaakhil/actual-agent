# Prompt: Appointment Booking

## Scenario
A caller wants to schedule an appointment. The agent needs to capture all required booking details, offer available times, confirm the appointment, and set expectations.

---

## Example Conversation

**[Phone rings]**

**Agent:** Hi, thanks for calling {{BUSINESS_NAME}}! How can I help you today?

**Caller:** Hi, I need to schedule an appointment.

**Agent:** Absolutely, I'd be happy to help you with that! What type of service are you looking to book?

**Caller:** I need a {{SERVICE_TYPE}}.

**Agent:** Perfect. And have you been to {{BUSINESS_NAME}} before?

**Caller:** No, this would be my first time.

**Agent:** Welcome! You're going to love it here. Let me get you set up. Can I start with your name?

**Caller:** David Martinez.

**Agent:** Great, David. And what's the best number to reach you?

**Caller:** 972-555-0238.

**Agent:** Got it. Now, do you have a preference for when you'd like to come in? Any particular day or time that works best?

**Caller:** Sometime next week would be great. Mornings are better for me.

**Agent:** Let me check what we have. We have openings on Tuesday at 9:00 AM or Thursday at 10:30 AM. Either of those work for you?

**Caller:** Tuesday at 9 works.

**Agent:** Perfect! Let me confirm everything:

- **Name:** David Martinez
- **Phone:** 972-555-0238
- **Service:** {{SERVICE_TYPE}}
- **Date:** Tuesday, {{DATE}} at 9:00 AM
- **Location:** {{ADDRESS}}

Does everything look right?

**Caller:** Yep, that's correct.

**Agent:** Awesome! A few quick things — since this is your first visit, please arrive about 10–15 minutes early so we can get your paperwork sorted. You'll want to bring a valid ID and your insurance card if you have one. We'll also send you a confirmation text at the number you gave me.

**Caller:** Sounds good. Do I need to do anything to prepare?

**Agent:** {{PREP_INSTRUCTIONS}}. Other than that, just show up and we'll take great care of you!

**Caller:** Great, thank you!

**Agent:** You're welcome, David! We'll see you Tuesday at 9. If anything comes up and you need to reschedule, just give us a call or text back. Have a great rest of your day!

---

## Key Techniques

1. **Identify service first** — Ensures correct appointment type and duration
2. **New vs. returning** — Adjusts flow (new patients need more info)
3. **Offer specific slots** — "Tuesday at 9 or Thursday at 10:30" is better than "when do you want to come in?"
4. **Full confirmation readback** — Reduces no-shows and errors
5. **First-visit prep** — Proactively share what they need to know
6. **Confirmation text** — Sets up the reminder sequence
7. **Easy reschedule** — Reduces no-shows by lowering friction

## Appointment Data Captured

| Field | Value |
|-------|-------|
| Name | David Martinez |
| Phone | 972-555-0238 |
| Service | {{SERVICE_TYPE}} |
| Date/Time | Tuesday, {{DATE}} at 9:00 AM |
| New Patient | Yes |
| Special Notes | First visit — needs paperwork |
| Reminder Scheduled | 48h + 2h before |
| Status | Confirmed |

## Handling Common Objections

**"I don't know my schedule yet."**
> "No problem! I can pencil you in for [SLOT] and you can confirm by [DATE]. If we don't hear from you, we'll give you a quick call. Or I can take your number and call you back once you know — whichever is easier."

**"Do you have anything sooner?"**
> "Let me check for cancellations... [If available:] Actually, we just had an opening on [DATE] at [TIME] — want that one? [If not:] That's the soonest we have right now, but I can put you on our cancellation waitlist and call you if something opens up."

**"That's too expensive."**
> "I understand — let me see what options we have. We do offer [PAYMENT_PLANS/FINANCING/PROMOTIONS]. Would that help? I can also have {{OWNER_NAME}} call you to discuss options."

**"I need to check with my spouse/partner."**
> "Of course! I can hold a tentative spot for you until [DATE]. Just call or text us when you're ready to confirm. Want me to text you the details so you can share them?"
