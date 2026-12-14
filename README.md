# Smart Digital Grievance Redressal Portal

A campus complaint portal built as a BCA course project (CN 312) at BIT Mesra, Lalpur Campus, Ranchi.

A student files a complaint online. The portal sends it to the right office, sets its priority, and moves it up to a higher office if it is not resolved in time.

## What it does
- **Login with captcha:** student and admin tabs, a 5-character captcha, and a lock after repeated wrong passwords.
- **Complaint form:** type, description, priority (auto or manual), optional photo, anonymous option, and a complaint ID.
- **Auto routing:** each complaint type has its own ladder of offices (for example, Hostel: Warden, Coordinator, Director).
- **Auto priority:** keyword-based high, medium or low priority.
- **Auto escalation:** a complaint moves up one office if it is not resolved in 1 day (high), 3 days (medium) or 5 days (low).
- **Roles:** students see their own complaints, offices see complaints at their level, and the Registrar sees all.
- **Tracking:** status, replies, history and a rating after a complaint is resolved.
- **Forgot password:** checks username, email, roll number and date of birth.

## Try it
Open `index.html` in a browser. It is one self-contained file and needs no server. Data is saved in the browser (localStorage).

Demo buttons on the site: **+1 day** (to show escalation without waiting) and **Click again to reset**.

## Repository contents
| File | What it is |
|---|---|
| `index.html` | The working website (HTML, CSS and JavaScript) |
| `grievance.sql` | MySQL design with 6 tables: users, flow_levels, complaints, replies, history, feedback |
| `Project_Report.pdf` / `Project_Report.docx` | Project report |
| `Grievance_Portal_PPT.pptx` / `Grievance_Portal_PPT.pdf` | Viva presentation |

## Known limits
- Data is saved per browser, not in a shared database. The MySQL design is ready but not connected yet.
- Passwords are stored as plain text in this prototype.
- Priority uses fixed keywords, and a student can change it by hand.
- Escalation is checked when the portal is used, since there is no server running in the background.

## Next steps
Connect MySQL, hashed passwords and server-side checks, email or SMS notifications, duplicate-complaint detection, PDF or Excel reports, reopening of complaints, smarter priority detection, and a server timer for escalation.

## Team (Group 14)
Apurva Verma, Rashi Sinha, Nikhil Purty, Rahul Raj, Adarsh Shandilya. Guide: Dr. Amrita Priyam.
