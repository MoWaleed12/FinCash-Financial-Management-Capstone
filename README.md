# FinCash Finance System

FinCash is a school finance management capstone built with ASP.NET Core 8, SQL Server, and a Next.js/React frontend. It is designed to bring transaction preparation, approval, ledger posting, budget visibility, and reporting into one workflow.

## Project status

This is a capstone and local release candidate. It has a browser-based demonstration and a backend implementation with SQL scripts. The connected frontend, API, and database still need to be configured together in a developer environment before use with real records. The EGP 500,000 budget is illustrative demo data. Do not enter real school financial information.

## What is included

- `Backend/` — ASP.NET Core Web API, authentication, ledger, journal submission and review workflow, and database scripts.
- `Frontend/` — Next.js interface and standalone ledger demonstration.
- `FinancialsHub.sql` — original database schema from the source project.
- `docs/reports/` — project plans, change reports, handover, and acceptance checklist in Markdown and PDF.
- `docs/brand/` — FinCash logo asset.

## Quick preview

Open `Frontend/public/ledger/index.html` in a browser. It runs the standalone demo with sample data in that browser and does not connect to SQL Server.

## Run the frontend

Install Node.js 20.9 or later, then run from `Frontend/`:

```powershell
npm ci
npm run dev
```

Open `http://localhost:3000`. Copy `.env.example` to `.env.local` and set the API URL if you are running the local backend. Some screens need an available API.

## Run the backend

Install the .NET 8 SDK and SQL Server LocalDB or SQL Server. Copy `Backend/appsettings.example.json` to `Backend/appsettings.json`, set a local database connection, and replace the JWT key with a private random secret. Keep `appsettings.json` and `.env.local` out of Git.

Apply the ledger scripts in order to a development database:

1. `Backend/Database/001_CreateLedger.sql`
2. `Backend/Database/002_LedgerPeriodAndReversal.sql`
3. `Backend/Database/003_JournalSubmissions.sql`

Then run:

```powershell
dotnet run --project .\Backend\FinancialsHubWebAPI.csproj
```

Use the address printed by ASP.NET Core. `FinancialsHub.sql` is the original schema; review it separately before applying it to a database.

## Roles and approval flow

Staff prepare and submit balanced journal entries with supporting documents. An administrator reviews the submission and approves or rejects it. Approval posts the journal to the ledger. The API enforces the decision rules; the standalone browser demo is for presentation only.

## Security and deployment

The repository intentionally contains example configuration only. Create local secrets for your machine. Before deployment, configure HTTPS, production database credentials, a strong secret store, backups, monitoring, and a reviewed migration plan. This capstone is not certified for production financial operations.

## Reports

See `docs/reports/` for the team handover, feature plan, backend technical/change reports, current release notes, and acceptance testing checklist.
