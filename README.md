# FinCash Finance System

FinCash is a school finance management capstone built with ASP.NET Core 8, SQL Server, and a Next.js/React frontend. It brings transaction preparation, review, ledger posting, budget visibility, and reporting into one workflow.

## Get the full project

The repository stores the application source in [FinCash_Role_Access_Release.zip](https://github.com/MoWaleed12/FinCash-Financial-Management-Capstone/raw/refs/heads/main/FinCash_Role_Access_Release.zip). Clone this repository or download that ZIP, then extract it. The extracted project contains the Backend, Frontend, SQL scripts, logo, and team reports. Open the extracted folder in Visual Studio 2022 Community or VS Code.

For a clone, use:

```powershell
git clone https://github.com/MoWaleed12/FinCash-Financial-Management-Capstone.git
cd FinCash-Financial-Management-Capstone
Expand-Archive .\FinCash_Role_Access_Release.zip -DestinationPath .\FinCash
```

## Run the frontend

Install Node.js 20.9 or later with npm. From the extracted `FinCash/` project folder:

```powershell
cd .\Frontend
npm ci
npm run dev
```

Open http://localhost:3000. Some screens need the backend API and database running.

## Run the backend

Install the .NET 8 SDK and SQL Server LocalDB or SQL Server. Open `Backend/FinancialsHubWebAPI.csproj` in Visual Studio 2022 Community, or from the extracted project folder run:

```powershell
dotnet run --project .\Backend\FinancialsHubWebAPI.csproj
```

Configure a local database and private JWT key. Never commit passwords, database credentials, or signing keys. The detailed setup is in the README inside the ZIP. The ledger scripts are in `Backend/Database/` and should be applied in order to a development database.

## Roles and approval flow

SuperAdmin manages administrator accounts and reviews organization-wide finance items. Admin manages staff and accountants and reviews the shared queue. Accountants and Staff prepare transactions and journal submissions. Staff see only their own reports. The API enforces these rules.

## Status and reports

The EGP 500,000 budget is illustrative demo data. This capstone is not verified as a production finance system; do not enter real school financial records. The release ZIP includes Markdown and PDF reports, setup notes, and acceptance checks.
