# MANPUR AGRO

Mobile-friendly farm management dashboard for the Manpur, Azamgarh farm.

## Current implementation

- Daily farm operations register (plot, crop, work category, status, labour and cost)
- Inventory with stock IN / OUT movements and low-stock alerts
- Crop / harvest production register
- Customer sales with amount received and outstanding dues
- Expense register with category and payment status
- Date-filtered financial summary and category/product breakdown
- JSON backup and restore

## Run / deploy

The current UI is a static HTML application. Open `index.html` in a modern browser or deploy this repository as a static site on Vercel.

## Data and important limitation

The current browser build stores records in that browser's LocalStorage. It does not yet provide cloud sync, user accounts, cross-device access, or concurrent multi-user editing. Do not treat the current static build as a shared farm database.

## Cloud backend

`database/schema.sql` contains the initial PostgreSQL schema for the planned Neon backend. The schema is a starting point and must be reviewed before applying. Cloud connection requires a provisioned Neon project, protected server-side environment variables, API routes, authentication, authorization, and migration/testing. Never put a database connection string or privileged secret in browser JavaScript.

## Accounting note

The dashboard's operating result is recorded sales value minus recorded expenses. Stock purchases and labour entered under farm work are not automatically posted into expenses; enter costs once only to avoid double counting. This is an operational estimate, not audited accounts or tax software.

## Safety

- Export backups regularly until cloud backup is implemented.
- Verify stock units and quantities before saving movements.
- Keep production and sales quantities consistent manually; automated lot-level stock deduction is not yet implemented.
