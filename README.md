# ISPSC Cervantes – BSED English Academic Portal starter

## Files
- `index.html`: responsive front-end demonstration, includes the full BSED English prospectus supplied in the conversation.
- `schema.sql`: starter PostgreSQL schema for a future authenticated, multi-user system.

## Run the front-end demo
Open `index.html` in a modern browser. It is mobile responsive. Demo grades and profile data are stored only in that browser's local storage.

## Important limitations
This is NOT a production portal. It has no real login, server, shared database, grade approval security, or institutional hosting. The role selector is only a UI preview and is not access control. Do not enter actual student names, IDs, grades, or confidential information.

## Production deployment checklist
1. Obtain written campus authorization and coordinate with the Campus Director, Registrar, ICT personnel, and Data Protection Officer.
2. Provision an institution-approved hosting account and managed PostgreSQL/Auth service (e.g. an institution-approved Supabase project or campus server).
3. Review and adapt `schema.sql`; seed the approved BSED English curriculum and academic terms.
4. Implement authentication, password recovery, role/record-level access policies, server-side grade approval, audit logging, backups, and monitoring. Test all policies using separate student, faculty, program head, and registrar accounts.
5. Import verified student/faculty accounts through a controlled process. Never share a common student password.
6. Conduct security, privacy, accessibility, and user-acceptance testing before any real data is loaded.
7. Deploy to an institution-controlled domain or approved hosting URL and distribute individual login instructions securely.

## Curriculum source
The curriculum list follows the uploaded BSED English Prospectus / Student Grade Record, effective SY 2025–2026. Confirm the current approved curriculum and subject units with the Registrar before production use.
