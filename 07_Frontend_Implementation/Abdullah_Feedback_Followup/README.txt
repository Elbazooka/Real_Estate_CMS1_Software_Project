ABDULLAH MODULE — FEEDBACK & FOLLOW-UP (US-8 TO US-11)
=========================================================

Contents
--------
- index.html: Feedback & Follow-up frontend page.
- This page is an additional frontend module and is kept separate from
  the existing real-estate.rar package to preserve the original files.

Frontend / Backend Connection
-----------------------------
- API base URL in index.html: http://127.0.0.1:5000/api
- Login: POST /login
- Upcoming follow-ups: GET /followups?status=Pending&limit=200&employee_id={id}
- Customers list: GET /clients?limit=200
- Customer feedback history: GET /clients/{client_id}/feedback
- Save customer feedback: POST /clients/{client_id}/feedback
- Requests use the JWT access token in the Authorization: Bearer header.

Run Notes (as supplied with Abdullah's work)
--------------------------------------------
1. Start MySQL from XAMPP.
2. Create/import the real_estate_crm database using the project's SQL file:
   05_Database/02_real_estate_crm_v4.sql
3. Start the backend from its crm_backend folder:
   uv venv
   .venv\Scripts\activate
   uv pip install -r requirements.txt
   python app.py
4. Open index.html in Chrome and sign in with a valid backend account.

Integration Notes / Known Backend Gaps
--------------------------------------
The supplied Abdullah README identifies these items for the backend team:
- US-8: FeedbackDate is currently a DATE; the requirement described in the
  supplied notes expects date and time.
- US-10: POST /followups does not currently reject past dates; the page
  performs a client-side future-date check.
- US-11: There is no GET /followups/upcoming endpoint; this page currently
  filters and sorts the returned follow-ups in the browser.

These are recorded as handoff notes, not represented as completed backend fixes.
The AI feature was explicitly marked as not yet implemented in the supplied notes.
