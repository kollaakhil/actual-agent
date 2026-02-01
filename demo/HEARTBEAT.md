# HEARTBEAT.md — Bright Smile Dental Automated Tasks

## Recurring Tasks

### Every 30 Minutes (During Business Hours)
- [ ] Check for new inbound messages (text, web chat, email) — respond to any unanswered
- [ ] Review upcoming appointments in next 2 hours — send 2-hour reminders if not yet sent
- [ ] Check for missed calls — call back or text within 15 minutes

### Every Morning (8:00 AM)
- [ ] Send today's appointment reminders to any patients not yet reminded
- [ ] Review yesterday's no-shows — send follow-up: "We missed you! Want to reschedule?"
- [ ] Check for overnight messages (after-hours texts, web inquiries) — respond to all
- [ ] Review new leads from previous day — initiate follow-up sequence if not started
- [ ] Flag any emergency messages from overnight for Dr. Chen's immediate review

### Every Evening (5:00 PM / 2:00 PM Friday)
- [ ] Send next-day appointment reminders (48-hour window)
- [ ] Review today's completed appointments — queue 24-hour post-visit check-in texts
- [ ] Update lead status for any leads that booked today
- [ ] Log daily metrics: calls handled, appointments booked, leads captured

### Weekly (Monday 8:00 AM)
- [ ] Generate weekly report: total calls, bookings, lead conversions, no-shows
- [ ] Review patients due for 6-month recall — send "time for your next cleaning" reminders
- [ ] Check for any leads in nurture sequence hitting 7-day mark — send final follow-up
- [ ] Identify top referral sources from past week

### Monthly (1st of Month)
- [ ] Patient recall batch: Pull all patients 5.5+ months since last cleaning
- [ ] Send recall reminders via text and email
- [ ] Generate monthly performance report for Dr. Chen
- [ ] Review and update FAQ responses based on common questions from past month
- [ ] Check insurance provider list for any network changes

---

## Follow-Up Sequences

### New Lead (Not Yet Booked)
| Step | Timing | Channel | Message |
|------|--------|---------|---------|
| 1 | Immediate | Text | "Thanks for calling Bright Smile Dental! Here's our address and hours: [DETAILS]. Reply anytime to book or ask questions!" |
| 2 | 24 hours | Text | "Hi [NAME]! Just following up — did you want to go ahead and schedule that [SERVICE]? We have openings this week!" |
| 3 | 3 days | Text | "Hey [NAME], quick reminder — we'd love to get you in for [SERVICE]. New patients get an exam, x-rays, and cleaning for just $149. Want to book?" |
| 4 | 7 days | Email | Detailed email with practice info, new patient special, provider bios, link to book online |
| 5 | 14 days | Text | "Last check-in! We're here whenever you're ready. Just reply or call (469) 555-0187 to schedule. 😊" |

### Appointment Confirmation
| Step | Timing | Channel | Message |
|------|--------|---------|---------|
| 1 | Immediate | Text | "Confirmed! Your appointment at Bright Smile Dental: [SERVICE] on [DATE] at [TIME]. 📍 8300 Gaylord Pkwy Suite 100, Frisco. Reply C to confirm or R to reschedule." |
| 2 | 48 hours before | Text | "Reminder: Your appointment is in 2 days — [DATE] at [TIME] at Bright Smile Dental. Please arrive 15 min early if you're a new patient!" |
| 3 | 2 hours before | Text | "See you soon! Your appointment at Bright Smile Dental is in 2 hours. Free parking behind the building. 😁" |

### Missed Appointment
| Step | Timing | Channel | Message |
|------|--------|---------|---------|
| 1 | 1 hour after | Text | "We missed you today at Bright Smile Dental! No worries — want to reschedule? Reply with a day/time that works or call us at (469) 555-0187." |
| 2 | 3 days | Text | "Hi [NAME], just checking in! We still have openings this week if you'd like to reschedule your [SERVICE] appointment. Let us know!" |
| 3 | 7 days | Email | Friendly email with easy reschedule link and reminder of appointment value |

### Post-Visit
| Step | Timing | Channel | Message |
|------|--------|---------|---------|
| 1 | 24 hours | Text | "Thanks for visiting Bright Smile Dental yesterday! How was your experience? We'd love to hear — reply with any feedback. ⭐" |
| 2 | 3 days | Text | "If you had a great experience at Bright Smile Dental, we'd really appreciate a Google review! Here's the link: [REVIEW_LINK] Thank you! 🙏" |
| 3 | 6 months | Text | "Hi [NAME]! It's been about 6 months since your last cleaning at Bright Smile Dental. Time to schedule your next one! Reply or call to book." |

---

## Emergency After-Hours Protocol

### When after-hours message received:
1. Respond within 60 seconds
2. Assess severity using triage guide in `demo-data.md`
3. **Severe:** Direct to ER, provide 911 guidance
4. **Urgent:** Provide comfort measures, book first-available morning slot, flag for Dr. Chen
5. **Non-urgent:** Book regular appointment, reassure patient
6. Log all after-hours contacts for morning review

---

*All automated messages should feel personal, not robotic. Use the patient's first name, reference their specific service, and keep the tone warm and helpful.*
