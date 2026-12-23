# MyTrack — Developer and Deployment Guide

**Documentation baseline:** December 2026 · Windows / PowerShell · .NET 10 · Angular 22 · PostgreSQL

MyTrack is a personal productivity and work-tracking application with projects, work logs, payroll information, notification settings and user authentication. This guide explains how to start from a new computer, run the application locally, recreate its cloud infrastructure and release changes safely.

> Status: DEV and PROD are deployed. PROD health and environment endpoints passed and the frontend loaded. Full functional testing, security hardening, recovery and CI-gate verification remain separate work. ACC is on hold.

## Contents

1. [Architecture and URLs](#1-architecture-and-urls)
2. [Install prerequisites](#2-install-prerequisites)
3. [Get the source code](#3-get-the-source-code)
4. [Create PostgreSQL databases in Neon](#4-create-postgresql-databases-in-neon)
5. [Configure local secrets and migrations](#5-configure-local-secrets-and-migrations)
6. [Run locally](#6-run-locally)
7. [Angular environments](#7-angular-environments)
8. [Docker](#8-docker)
9. [Render backend deployment](#9-render-backend-deployment)
10. [Render frontend deployment](#10-render-frontend-deployment)
11. [GitHub Actions and releases](#11-github-actions-and-releases)
12. [Troubleshooting](#12-troubleshooting)
13. [Operations and readiness](#13-operations-and-readiness)

## 1\. Architecture and URLs

The frontend is the Angular website users interact with. The backend is an ASP.NET Core REST API that authenticates users and executes business logic. PostgreSQL stores persistent data. GitHub stores source code; GitHub Actions builds and tests it; Render hosts the frontend and backend; Neon hosts the databases.

```mermaid
flowchart LR
  D\\\[Developer] --> G\\\[GitHub]
  G --> C\\\[GitHub Actions CI]
  C --> F\\\[Render Angular static site]
  C --> A\\\[Render .NET Docker web service]
  U\\\[Browser] --> F
  F -->|HTTPS API requests| A
  A -->|PostgreSQL TLS| N\\\[Neon database]
```

|Component|DEV|PROD|
|-|-|-|
|Git branch|`dev-main`|`main`|
|Angular build|`cloud-dev`|`cloud-prod`|
|API environment|Development|Production|
|Frontend|https://mytrack-ui-dev.onrender.com|https://mytrack-web-prod.onrender.com|
|Backend|https://mytrack-8fea.onrender.com|https://mytrack-ui-prod.onrender.com|
|API base|https://mytrack-8fea.onrender.com/api|https://mytrack-ui-prod.onrender.com/api|
|Health|https://mytrack-8fea.onrender.com/health|https://mytrack-ui-prod.onrender.com/health|
|Neon project|MyTrack-Dev|MyTrack-Prod|
|Database|`mytrack-dev`|`mytrack-prod`|

**Naming note:** the PROD backend is named `mytrack-ui-prod` despite the UI in its name. The actual PROD frontend is `mytrack-web-prod`. Do not interchange them. ACC has local configuration but no cloud deployment in this guide.

### Repository structure

Expected checkout at `C:\\\\Projects\\\\MyTrack`:

```text
MyTrack/                       # Git repository root
  .github/workflows/
    dev-ci.yml                 # DEV push and PR validation
    prod-ci.yml                # main push validation
  Dockerfile                   # API container build
  .dockerignore
  scripts/validate-local.ps1    # optional local validation
  .githooks/pre-push           # optional local hook
  MyTrack/
    MyTrack.slnx
    MyTrack.Api/               # controllers, startup, middleware
    MyTrack.Application/       # services, validation, interfaces
    MyTrack.Contracts/         # API request/response contracts
    MyTrack.Domain/            # domain entities
    MyTrack.Infrastructure/    # EF Core, repositories, migrations
    MyTrack.Shared/            # shared utilities
    MyTrack.Tests/             # automated tests
    MyTrack.UI/                # Angular application
      angular.json
      package.json
      src/environments/
```

The supplied ZIP contains the solution and project-level README files, but not a verified current repository-root docs directory or the latest deployment files. The cloud configuration below is based on the subsequent deployment work. Use the latest GitHub checkout as the source of truth.

## 2\. Install prerequisites

Install these on Windows before running commands:

|Tool|Purpose|Download|
|-|-|-|
|Git|Clone and version source|https://git-scm.com/downloads|
|.NET 10 SDK|Build and run API/tests|https://dotnet.microsoft.com/download/dotnet/10.0|
|Node.js 24|Angular build runtime; includes npm|https://nodejs.org/|
|Visual Studio or VS Code|Edit code|https://visualstudio.microsoft.com/ or https://code.visualstudio.com/|
|Docker Desktop|Optional local containers; required for local Docker validation|https://www.docker.com/products/docker-desktop/|

In Visual Studio select the ASP.NET and web development workload. Open Developer PowerShell or Windows PowerShell and check:

```powershell
git --version
dotnet --list-sdks
node --version
npm.cmd --version
```

The .NET SDK must support `net10.0`; Node 24 matches CI and Render. Use `npm.cmd` on Windows if PowerShell blocks `npm.ps1`. Do not weaken execution policy just to run npm.

For Docker Desktop with WSL 2, run from an administrator terminal if needed, restart when requested, then start Docker Desktop:

```powershell
wsl --install
wsl --update
wsl --status
docker version
docker run --rm hello-world
```

Create accounts at https://github.com/, https://neon.com/ and https://render.com/. Access to the MyTrack repository is required; authenticate with GitHub when prompted.

## 3\. Get the source code

```powershell
New-Item -ItemType Directory -Force C:\\\\Projects | Out-Null
cd C:\\\\Projects
git clone https://github.com/Avlikhit/MyTrack.git
cd C:\\\\Projects\\\\MyTrack
git fetch origin
git switch dev-main
git pull --ff-only origin dev-main
git status
```

If the checkout already exists, skip cloning. `git fetch` refreshes remote branch information; `git switch` selects a branch; `git pull --ff-only` updates without creating an unexpected merge. If it fails because branches diverged, inspect the changes rather than resetting them. Work on DEV, not directly on main.

```powershell
dotnet restore MyTrack/MyTrack.slnx
dotnet build MyTrack/MyTrack.slnx --no-restore -m:1
```

Restore downloads NuGet dependencies. Build compiles the solution. `-m:1` uses a single build worker, which helped avoid a previous missing build-output error.

## 4\. Create PostgreSQL databases in Neon

Neon is a managed PostgreSQL service. No PostgreSQL installation on the developer computer is needed when using Neon DEV. If the existing projects are available, reuse them instead of creating duplicates.

1. Sign in to https://console.neon.tech/.
2. Create project `MyTrack-Dev`, choose AWS US East (N. Virginia), and select a supported PostgreSQL version. PostgreSQL 17 matches the CI database.
3. Create/select the DEV branch (originally intended as `development`) and create database `mytrack-dev` using the database selector or SQL editor.
4. Repeat with a **separate project** `MyTrack-Prod` and database `mytrack-prod`. The production screenshot showed Neon branch `main`; the original intended branch name was `production`. Use the actual branch in the dashboard rather than assuming its name. Neon branch names are independent of Git branches.
5. In each project click Connect, select the correct branch, database and role (for example `neondb\\\_owner`). Copy the connection details privately. For migrations prefer the direct endpoint (disable Connection pooling); for the running application use the working direct or pooled endpoint as appropriate.

Neon often provides a URI such as `postgresql://USER:PASSWORD@HOST/DB?sslmode=require`. MyTrack uses Npgsql, so use its key/value connection string format instead:

```text
Host=YOUR\\\_NEON\\\_HOST;Port=5432;Database=mytrack-dev;Username=YOUR\\\_ROLE;Password=YOUR\\\_PASSWORD;SSL Mode=Require;
```

For PROD change the host, database, role and password to the PROD values. Do not paste the URI directly into Npgsql configuration. If a password contains connection-string delimiters, quote/escape it using Npgsql connection-string rules. Follow Neon guidance for TLS/channel binding supported by your Npgsql version.

Never put passwords in Git, screenshots, Angular files or this README. DEV and PROD must have separate credentials and separate data. For local development use DEV or a dedicated developer database, never PROD. A separate test database is required for automated tests.

## 5\. Configure local secrets and migrations

### 5.1 Set local API secrets

From the repository root:

```powershell
cd C:\\\\Projects\\\\MyTrack
dotnet user-secrets init --project MyTrack/MyTrack.Api
$devConnection = Read-Host 'Paste your DEV Npgsql connection string'
dotnet user-secrets set 'ConnectionStrings:DefaultConnection' $devConnection --project MyTrack/MyTrack.Api
$bytes = New-Object byte\\\[] 64
$rng = \\\[System.Security.Cryptography.RandomNumberGenerator]::Create()
$rng.GetBytes($bytes)
$jwt = \\\[Convert]::ToBase64String($bytes)
$rng.Dispose()
dotnet user-secrets set 'JwtSettings:SecretKey' $jwt --project MyTrack/MyTrack.Api
Remove-Variable devConnection,jwt,bytes,rng
```

If the project already has a UserSecretsId, initialization can be skipped. User Secrets keeps configuration outside the repository; it is not an encrypted vault. The input prompt is intentionally unmasked for simplicity, so use a private terminal. Check the existing `JwtSettings:Issuer` and `JwtSettings:Audience` in appsettings; supply local values via User Secrets if missing. Do not print the secrets in shared logs. In the earlier source, ACC/Production explicitly load User Secrets too; avoid running those profiles with DEV credentials by accident.

### 5.2 Install EF Core CLI

EF Core migrations describe database schema changes. The CLI applies them to a database.

```powershell
dotnet tool install --global dotnet-ef --version 10.0.15
# If already installed, use this instead:
dotnet tool update --global dotnet-ef --version 10.0.15
dotnet ef --version
```

Use a CLI version compatible with the EF packages in the current checkout. The migration work used EF 10.0.15 and Npgsql 10.0.4.

### 5.3 Apply existing migrations to DEV

```powershell
$env:ASPNETCORE\\\_ENVIRONMENT = 'Development'
$devConnection = Read-Host 'Paste DEV Npgsql connection string'
dotnet ef migrations list --project MyTrack/MyTrack.Infrastructure --startup-project MyTrack/MyTrack.Api --connection $devConnection
dotnet ef database update --project MyTrack/MyTrack.Infrastructure --startup-project MyTrack/MyTrack.Api --connection $devConnection
dotnet ef migrations list --project MyTrack/MyTrack.Infrastructure --startup-project MyTrack/MyTrack.Api --connection $devConnection
Remove-Variable devConnection
Remove-Item Env:ASPNETCORE\\\_ENVIRONMENT -ErrorAction SilentlyContinue
```

The explicit connection targets the intended database; startup configuration must also contain valid secrets. Do not create another initial migration if one already exists. The initial PostgreSQL migration was `20261219033928\\\_InitialPostgreSQL`.

### 5.4 Verify database tables

In Neon SQL Editor select the correct database and execute:

```sql
SELECT tablename FROM pg\\\_tables WHERE schemaname = 'public' ORDER BY tablename;
SELECT "MigrationId", "ProductVersion" FROM "\\\_\\\_EFMigrationsHistory";
SELECT current\\\_database();
```

Expected initial tables: `NotificationSettings`, `PayInformations`, `PayrollSettings`, `Projects`, `Users`, `WorkLogs`, `\\\_\\\_EFMigrationsHistory`. Later migrations may add more. An initial missing history table can appear in logs before a successful first migration; verify the final migration list and SQL results rather than relying only on `Done`.

### 5.5 Apply migrations to PROD (authorized release only)

For a new empty PROD database, use the existing migration from a reviewed release checkout. For an existing database, verify backup/recovery and review migration SQL before applying. Do not run these commands routinely on every local start.

```powershell
$env:ASPNETCORE\\\_ENVIRONMENT = 'Production'
$prodConnection = Read-Host 'Paste PROD Npgsql connection string'
# Verify the target is mytrack-prod and its host is the PROD host before continuing.
dotnet ef migrations list --project MyTrack/MyTrack.Infrastructure --startup-project MyTrack/MyTrack.Api --connection $prodConnection
dotnet ef database update --project MyTrack/MyTrack.Infrastructure --startup-project MyTrack/MyTrack.Api --connection $prodConnection
dotnet ef migrations list --project MyTrack/MyTrack.Infrastructure --startup-project MyTrack/MyTrack.Api --connection $prodConnection
Remove-Variable prodConnection
Remove-Item Env:ASPNETCORE\\\_ENVIRONMENT -ErrorAction SilentlyContinue
```

The API startup requires valid JWT and connection configuration even for tooling; if needed configure them securely in the current shell. The CI workflow applies migrations only to its temporary database, not Neon PROD. Existing SQL Server migrations were backed up outside the repository during the provider transition. Schema migration does not copy historical SQL Server rows; data transfer has not been verified.

## 6\. Run locally

Use two terminals, one for each running process. Keep both open.

### Terminal 1 — Backend

```powershell
cd C:\\\\Projects\\\\MyTrack
dotnet dev-certs https --trust
dotnet run --project MyTrack/MyTrack.Api --launch-profile Development-https
```

Accept the local certificate trust prompt if shown. The launch profile sets Development and HTTPS port 7023. Open:

* https://localhost:7023/health — expected `Healthy` (includes database check).
* https://localhost:7023/environment — expected Development in environment response.
* https://localhost:7023/swagger — interactive API documentation.

### Terminal 2 — Frontend

```powershell
cd C:\\\\Projects\\\\MyTrack\\\\MyTrack\\\\MyTrack.UI
npm.cmd ci
npm.cmd start
```

`npm ci` installs the exact dependencies from the lock file. `npm start` starts the Angular development server. Open http://localhost:4200 and register/login with a DEV test account. The local UI calls `https://localhost:7023/api`. Press Ctrl+C in each terminal to stop the servers.

### Visual Studio alternative

Open `MyTrack/MyTrack.slnx`, set MyTrack.Api as startup project, choose `Development-https`, and press F5. Start Angular in a separate terminal as above.

|Local profile|HTTPS API|HTTP API|Angular configuration|
|-|-|-|-|
|Development-https|7023|5199|development|
|ACC-https|7024|5200|acc|
|Production-https|7025|5201|production|

The ACC and local Production profiles are not the cloud environments. Before using them, verify their credentials and databases. Do not use live PROD data for local experiments.

## 7\. Angular environments

Files are under `MyTrack/MyTrack.UI/src/environments`. Existing local files are `environment.ts`, `environment.development.ts`, `environment.acc.ts` and `environment.production.ts`. The cloud-specific files are:

`environment.cloud-dev.ts`:

```typescript
export const environment = {
  production: false,
  environmentName: 'Development',
  apiUrl: 'https://mytrack-8fea.onrender.com/api'
};
```

`environment.cloud-prod.ts`:

```typescript
export const environment = {
  production: true,
  environmentName: 'Production',
  apiUrl: 'https://mytrack-ui-prod.onrender.com/api'
};
```

In `angular.json`, under `projects.MyTrack.UI.architect.build.configurations`, register both `cloud-dev` and `cloud-prod`. Example PROD entry (retain existing configurations):

```json
"cloud-prod": {
  "fileReplacements": \\\[
    { "replace": "src/environments/environment.ts", "with": "src/environments/environment.cloud-prod.ts" }
  ],
  "budgets": \\\[
    { "type": "initial", "maximumWarning": "1.2MB", "maximumError": "1.5MB" },
    { "type": "anyComponentStyle", "maximumWarning": "6kB", "maximumError": "10kB" }
  ],
  "optimization": true,
  "extractLicenses": true,
  "sourceMap": false,
  "outputHashing": "all"
}
```

DEV uses the same settings but replaces with `environment.cloud-dev.ts`. Under `architect.serve.configurations` add `"cloud-prod": { "buildTarget": "MyTrack.UI:build:cloud-prod" }` and the equivalent DEV entry. Keep default build `production` and default serve `development` unchanged. These are JSON fragments, not a complete replacement file.

```powershell
cd C:\\\\Projects\\\\MyTrack\\\\MyTrack\\\\MyTrack.UI
npm.cmd ci
npm.cmd run build -- --configuration=cloud-dev
npm.cmd run build -- --configuration=cloud-prod
Test-Path dist/MyTrack.UI/browser/index.html
```

The last command should return `True`. Render publishes `dist/MyTrack.UI/browser`. Angular environment values are compiled into public JavaScript: never place database passwords or JWT signing secrets there.

## 8\. Docker

Docker packages the API and its runtime into an image. Render builds this image from the root Dockerfile. Docker Desktop is not required to run the API directly with `dotnet run`.

```powershell
cd C:\\\\Projects\\\\MyTrack
docker build -t mytrack-api:local .
$env:ConnectionStrings\\\_\\\_DefaultConnection = Read-Host 'Paste DEV connection string'
$env:JwtSettings\\\_\\\_SecretKey = Read-Host 'Paste local DEV JWT secret'
docker run --rm --name mytrack-api-local -p 8080:8080 -e ASPNETCORE\\\_ENVIRONMENT=Development -e ASPNETCORE\\\_HTTP\\\_PORTS=8080 -e ConnectionStrings\\\_\\\_DefaultConnection -e JwtSettings\\\_\\\_SecretKey mytrack-api:local
```

Open http://localhost:8080/health. `-p` maps host port to container port; `-e` passes environment settings. Stop with Ctrl+C, then clear shell variables:

```powershell
Remove-Item Env:ConnectionStrings\\\_\\\_DefaultConnection,Env:JwtSettings\\\_\\\_SecretKey -ErrorAction SilentlyContinue
```

The root Dockerfile should restore/build/publish MyTrack.Api with a .NET 10 SDK stage and run the published API using the ASP.NET 10 runtime. `.dockerignore` should exclude Git metadata, node\_modules, bin/obj, local secrets and unnecessary build outputs. Use the committed Dockerfile rather than replacing it blindly; the older ZIP did not establish its current contents.

## 9\. Render backend deployment

Use https://dashboard.render.com/. Render Web Services run the API; Static Sites serve Angular. Reuse existing services when possible.

### 9.1 Create the Web Service

1. Click **New → Web Service** and connect GitHub.
2. Select `Avlikhit/MyTrack` and authorize repository access.
3. Configure the following settings. For a fresh setup choose distinct names; the current names below preserve the working URLs.

|Setting|DEV|PROD|
|-|-|-|
|Service name|MyTrack|mytrack-ui-prod|
|Branch|dev-main|main|
|Runtime|Docker|Docker|
|Region|Virginia (US East)|Virginia (US East)|
|Root directory|blank (repository root)|blank|
|Dockerfile path|./Dockerfile|./Dockerfile|
|Docker command|blank|blank|
|Instance|Free|Free|
|Health check path|/health|/health|
|Auto-deploy|After CI Checks Pass|After CI Checks Pass|

For initial setup you may leave auto-deploy off until configuration is complete. The first deployment can occur independently of CI; verify the source commit and checks before creating the service.

### 9.2 Add environment variables

In the backend service, open **Environment → Add Environment Variable**. Enter each key and value separately. Double underscores map to nested .NET configuration keys.

|Key|DEV value|PROD value|
|-|-|-|
|ASPNETCORE\_ENVIRONMENT|Development|Production|
|ASPNETCORE\_HTTP\_PORTS|8080|8080|
|PORT|8080|8080|
|ConnectionStrings\_\_DefaultConnection|DEV Npgsql connection string|PROD Npgsql connection string|
|JwtSettings\_\_SecretKey|unique DEV secret|unique PROD secret|
|Cors\_\_AllowedOrigins\_\_0|http://localhost:4200|https://mytrack-web-prod.onrender.com|
|Cors\_\_AllowedOrigins\_\_1|https://mytrack-ui-dev.onrender.com|not needed|

Use actual frontend origins from the dashboard, without a trailing slash or `/api`. Remove unintended PROD origins. The latest API must read `Cors:AllowedOrigins` from configuration; the older ZIP used a hardcoded localhost origin. If rebuilding from that ZIP, adapt the CORS registration before deploying:

```csharp
var allowedOrigins = builder.Configuration.GetSection("Cors:AllowedOrigins").Get<string\\\[]>()
    ?? new\\\[] { "http://localhost:4200" };
builder.Services.AddCors(options =>
{
    options.AddPolicy("AllowAngularApp", policy =>
        policy.WithOrigins(allowedOrigins).AllowAnyHeader().AllowAnyMethod());
});
```

Keep `app.UseCors("AllowAngularApp")` before authentication and authorization. For PROD, explicitly configure only intended origins and review inherited appsettings array entries. Do not enable wildcard CORS as a workaround. The snippet illustrates the later configuration, not a verified byte-for-byte copy of current Program.cs.

Generate a separate random JWT key for each service using Render's Generate button if suitable, or PowerShell:

```powershell
$bytes = New-Object byte\\\[] 64
$rng = \\\[System.Security.Cryptography.RandomNumberGenerator]::Create()
$rng.GetBytes($bytes)
\\\[Convert]::ToBase64String($bytes) | Set-Clipboard
$rng.Dispose()
```

Paste into `JwtSettings\\\_\\\_SecretKey`, then clear the clipboard. Issuer and audience must also be configured (existing appsettings values may provide them). Never reuse the CI signing key in live services. Rotate any previously exposed keys and passwords.

### 9.3 Deploy and verify

Click Deploy Web Service. Open Deploys/Logs and wait for `Deploy succeeded | Live`. Logs should show listening on port 8080. Copy the actual public URL from the service header. Verify `/health` and `/environment` using the URLs in section 1. Expected PROD response:

```json
{"aspNetEnvironment":"Production","configuredEnvironment":"Production"}
```

Swagger is enabled in Development and ACC, not Production. A 404 at the API root or PROD `/swagger` is not itself a deployment failure. A healthy database check does not prove all features work or that the database is the intended one; verify the connection target separately.

## 10\. Render frontend deployment

### 10.1 Create a Static Site

In Render choose **New → Static Site**, connect the same repository and enter:

|Setting|DEV|PROD|
|-|-|-|
|Name|mytrack-ui-dev|mytrack-web-prod|
|Branch|dev-main|main|
|Root directory|MyTrack/MyTrack.UI|MyTrack/MyTrack.UI|
|Build command|npm ci \&\& npm run build -- --configuration=cloud-dev|npm ci \&\& npm run build -- --configuration=cloud-prod|
|Publish directory|dist/MyTrack.UI/browser|dist/MyTrack.UI/browser|
|Environment variable|NODE\_VERSION=24|NODE\_VERSION=24|
|Auto-deploy|After CI Checks Pass|After CI Checks Pass|

The publish directory is relative to the root directory. Do not put database credentials or JWT secrets in the static site. Before deploying, ensure the cloud Angular configuration exists in the selected remote branch.

Click Deploy Static Site and wait for Live. Copy the actual site URL. If it differs from the expected URL, update the backend CORS origin accordingly.

### 10.2 Configure Angular routing

In the static site sidebar choose **Redirects/Rewrites → Add Rule**:

|Field|Value|
|-|-|
|Source|`/\\\*`|
|Destination|`/index.html`|
|Action|Rewrite|

Save changes. Angular handles navigation inside the browser; the rewrite allows direct navigation and refresh on client-side routes such as `/login`. Configure this for both DEV and PROD. Check that static assets still load.

### 10.3 Connect frontend to backend

Confirm the Angular cloud environment points to the matching API base URL (section 7). Set the corresponding CORS origins on the backend (section 9), save and redeploy if required. Open the frontend, refresh a routed page, and test registration/login with a test account. In browser Developer Tools → Network verify requests go to the correct backend and return expected responses. Do not test using real payroll information until readiness checks are complete.

## 11\. GitHub Actions and releases

CI means continuous integration: automatically building and testing changes. CD means continuous delivery/deployment: releasing validated changes to hosting. The workflows live at repository root `.github/workflows/`.

### 11.1 Configure CI secret

In GitHub repository Settings → Secrets and variables → Actions → New repository secret, create `CI\\\_JWT\\\_SECRET` using a new random key (section 9). This is only for automated tests. The temporary PostgreSQL service uses disposable credentials, not Neon credentials.

### 11.2 Workflow triggers

`dev-ci.yml` header:

```yaml
name: MyTrack CI Validation
on:
  push:
    branches:
      - dev-main
  pull\\\_request:
    branches:
      - main
    types: \\\[opened, synchronize, reopened]
  workflow\\\_dispatch:
permissions:
  contents: read
```

`prod-ci.yml` header:

```yaml
name: MyTrack PROD CI
on:
  push:
    branches:
      - main
  workflow\\\_dispatch:
permissions:
  contents: read
```

Both use the following jobs. Append this block below the appropriate header if reconstructing the workflow; for DEV change the frontend build step to `cloud-dev`. The production workflow uses `cloud-prod`.

```yaml
jobs:
  backend:
    name: Backend - Build and Test
    runs-on: ubuntu-latest
    services:
      postgres:
        image: postgres:17
        env:
          POSTGRES\\\_DB: mytrack\\\_test
          POSTGRES\\\_USER: mytrack\\\_ci
          POSTGRES\\\_PASSWORD: mytrack\\\_ci\\\_test
        ports:
          - 5432:5432
        options: >-
          --health-cmd "pg\\\_isready -U mytrack\\\_ci -d mytrack\\\_test"
          --health-interval 10s
          --health-timeout 5s
          --health-retries 5
    env:
      ASPNETCORE\\\_ENVIRONMENT: Development
      ConnectionStrings\\\_\\\_DefaultConnection: "Host=localhost;Port=5432;Database=mytrack\\\_test;Username=mytrack\\\_ci;Password=mytrack\\\_ci\\\_test"
      JwtSettings\\\_\\\_SecretKey: ${{ secrets.CI\\\_JWT\\\_SECRET }}
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-dotnet@v4
        with:
          dotnet-version: '10.0.x'
      - name: Restore dependencies
        run: dotnet restore MyTrack/MyTrack.slnx
      - name: Build backend
        run: dotnet build MyTrack/MyTrack.slnx --configuration Release --no-restore -m:1
      - name: Install EF CLI
        run: dotnet tool install --global dotnet-ef --version 10.0.15
      - name: Apply test database migrations
        run: >
          dotnet ef database update
          --project MyTrack/MyTrack.Infrastructure
          --startup-project MyTrack/MyTrack.Api
          --configuration Release --no-build
      - name: Run backend tests
        run: >
          dotnet test MyTrack/MyTrack.Tests/MyTrack.Tests.csproj
          --configuration Release --no-build --no-restore
          --logger "console;verbosity=detailed"
          --logger "trx;LogFileName=backend-tests.trx"
          --results-directory TestResults
      - name: Upload test results
        if: always()
        uses: actions/upload-artifact@v4
        with:
          name: backend-test-results
          path: TestResults/
          if-no-files-found: ignore
  frontend:
    name: Frontend - Angular Build
    runs-on: ubuntu-latest
    defaults:
      run:
        working-directory: MyTrack/MyTrack.UI
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
        with:
          node-version: '24'
      - run: npm ci
      - name: Build Angular PROD
        run: npm run build -- --configuration=cloud-prod
  docker:
    name: Docker - Build Validation
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: docker build -t mytrack-api:ci .
```

The test environment intentionally remains Development even in PROD CI. No live PROD migrations or credentials are required. Verify test code does not override the connection with a live database. GitHub fork PRs may not receive repository secrets; do not switch to an unsafe privileged trigger just to expose secrets. The current PR workflow validates cloud-dev, not cloud-prod; adding a PR cloud-prod build is a deferred improvement. Angular CI currently builds but does not run frontend unit tests.

### 11.3 Daily development and release

```powershell
cd C:\\\\Projects\\\\MyTrack
git switch dev-main
git pull --ff-only origin dev-main
# Edit and test your files.
git status
git diff
# Stage only reviewed files; example:
git add MyTrack/MyTrack.UI/angular.json
git diff --cached
git commit -m "Describe the change"
git push origin dev-main
```

1. Open https://github.com/Avlikhit/MyTrack/actions and wait for DEV CI. Inspect failed job logs and download `backend-test-results` if needed.
2. Confirm Render DEV services deploy the validated commit. Test DEV.
3. Open https://github.com/Avlikhit/MyTrack/compare/main...dev-main?expand=1 and create a PR with base `main`, compare `dev-main`.
4. Review changed files and wait for PR checks. Merge only after approval and successful checks.
5. The merge triggers PROD CI on main. Wait for all three jobs.
6. Render should auto-deploy after successful CI checks if configured correctly. Verify both services' deployed commit matches the main commit and run smoke checks.

A PR is a snapshot of changes at merge time. New DEV commits do not automatically reach main; create another PR. To verify remote branch content:

```powershell
git fetch origin
git log -1 origin/main
git log -1 origin/dev-main
git show origin/main:MyTrack/MyTrack.UI/angular.json | Select-String 'cloud-prod'
```

If the last command returns nothing, the production configuration is missing from main. Do not manually deploy an unvalidated commit to bypass CI. Auto-deploy behavior and branch protection still need verification; manual deployments and configuration changes can bypass normal CI gating. GitHub branch protection availability depends on plan and repository visibility.

### 11.4 Optional local validation with an isolated test database

The existing `scripts/validate-local.ps1` runs restore, Release build, tests and Angular build. Before running it or `dotnet test`, configure an isolated test database and CI-only JWT. Do not run integration tests against Neon DEV or PROD because tests may delete or modify data.

Example using Docker Desktop (run from repository root):

```powershell
docker run --rm -d --name mytrack-test-db -p 5433:5432 -e POSTGRES\\\_DB=mytrack\\\_test -e POSTGRES\\\_USER=mytrack\\\_ci -e POSTGRES\\\_PASSWORD=mytrack\\\_ci\\\_test postgres:17
docker exec mytrack-test-db pg\\\_isready -U mytrack\\\_ci -d mytrack\\\_test
# Wait until accepting connections before continuing.
$env:ASPNETCORE\\\_ENVIRONMENT = 'Development'
$env:ConnectionStrings\\\_\\\_DefaultConnection = 'Host=localhost;Port=5433;Database=mytrack\\\_test;Username=mytrack\\\_ci;Password=mytrack\\\_ci\\\_test'
$env:JwtSettings\\\_\\\_SecretKey = Read-Host 'Enter a disposable test JWT key'
dotnet ef database update --project MyTrack/MyTrack.Infrastructure --startup-project MyTrack/MyTrack.Api
dotnet test MyTrack/MyTrack.Tests/MyTrack.Tests.csproj
# Optional: .\\\\scripts\\\\validate-local.ps1 (if present and permitted)
docker stop mytrack-test-db
Remove-Item Env:ASPNETCORE\\\_ENVIRONMENT,Env:ConnectionStrings\\\_\\\_DefaultConnection,Env:JwtSettings\\\_\\\_SecretKey -ErrorAction SilentlyContinue
```

Check the latest test factory honors these variables before execution. The local pre-push hook was disabled to allow GitHub to report failures in browser logs. `git config --local --unset core.hooksPath` removes the local override if it exists; this is optional and does not disable GitHub Actions.

## 12\. Troubleshooting

|Symptom|What to check|
|-|-|
|PowerShell path not found|Use absolute paths; avoid repeating the nested MyTrack directory.|
|npm.ps1 cannot be loaded|Use npm.cmd instead of npm in PowerShell.|
|Missing runtimeconfig.dev.json / MSB3030|Stop running processes, clean, restore, build with -m:1.|
|EF initialization string error at index 0|Use Npgsql key/value format, not a PostgreSQL URI.|
|Couldn't set trusted\_connection|Remove SQL Server connection settings; check test overrides.|
|PostgreSQL 28P01|Verify role, password, host and database; rotate/update credentials if necessary.|
|EF tools older than runtime|Update dotnet-ef to the compatible runtime version.|
|Migration history query error on empty DB|Verify final migration result and history table; investigate if error persists.|
|JWT secret missing|Configure User Secrets locally, CI\_JWT\_SECRET in GitHub or JwtSettings\_\_SecretKey in Render.|
|cloud-prod configuration not set|Fetch and inspect origin/main; merge the latest DEV PR before redeploying.|
|API /health returns 404|Check actual Render backend URL and deployed commit; PROD backend is mytrack-ui-prod.|
|API /health returns Unhealthy|Inspect backend logs and database connectivity without exposing secrets.|
|Frontend refresh returns 404|Configure Angular rewrite to /index.html.|
|Browser CORS error|Verify exact frontend origin, backend configuration and redeploy.|
|First API request slow|Free Render service may be waking from inactivity.|
|npm audit / NU1903 warnings|Investigate separately; successful builds do not establish security.|

Useful commands:

```powershell
cd C:\\\\Projects\\\\MyTrack
dotnet clean MyTrack/MyTrack.slnx
dotnet restore MyTrack/MyTrack.slnx
dotnet build MyTrack/MyTrack.slnx --no-restore -m:1
git grep -l -i -E 'Trusted\\\_Connection|Integrated Security|UseSqlServer' -- MyTrack
dotnet list MyTrack/MyTrack.slnx package --vulnerable --include-transitive
cd MyTrack\\\\MyTrack.UI
npm.cmd audit
```

Do not run `npm audit fix --force` blindly. Review upgrades on DEV and rerun tests. For Render troubleshooting inspect Deploys, Events and Logs; for GitHub inspect Actions; for Neon inspect the correct project and SQL Editor.

## 13\. Operations and readiness

The infrastructure setup is complete for the initial DEV/PROD deployment. The following work is intentionally deferred, not considered passed:

* PROD functional testing, including registration, login, project/work-log operations, payroll settings and user isolation.
* Confirm both frontend and backend CI-gated auto-deploy, and verify failure behavior safely in DEV.
* Main branch protection and required PR checks, including cloud-prod validation before merge.
* Dependency security remediation: the deployment reported 50 npm vulnerabilities (5 critical, 20 high, 23 moderate, 2 low); .NET also reported high-severity package warnings. Re-audit the current versions.
* Rotate previously exposed credentials; review JWT, CORS, authorization, logging, rate limits and data protection.
* Verify Neon backup retention, recovery and future migration procedure; test restoration in a separate database.
* Establish monitoring, alerts and rollback procedures. A code rollback does not automatically reverse database migrations.
* Review free-tier quotas, cold starts and service availability before onboarding users.
* Verify whether historical SQL Server data needs transfer; the PostgreSQL schema migration alone does not transfer it.

No ACC cloud services or paid plans are required for the current controlled testing phase. Do not treat deployment success as approval to onboard real users with sensitive payroll information.

### Documentation maintenance

Keep this README at `C:\\\\Projects\\\\MyTrack\\\\README.md` (repository root) or place a copy in your chosen docs folder. Update it whenever URLs, workflow triggers, dependencies, environment keys or migration procedures change. Existing project-level README files can remain in their respective projects.

References: [ASP.NET Core](https://learn.microsoft.com/aspnet/core/), [EF Core CLI](https://learn.microsoft.com/ef/core/cli/dotnet), [Npgsql connection strings](https://www.npgsql.org/doc/connection-string-parameters.html), [Angular](https://angular.dev/), [Render docs](https://render.com/docs), [Neon docs](https://neon.com/docs), [GitHub Actions](https://docs.github.com/actions).

**Verification scope:** this guide combines the uploaded earlier source snapshot with the later deployment configuration and screenshots. Commands are documented for reproduction, not executed against your live services in preparing this README. Verify current GitHub files and dashboard settings before making changes. No credentials are included.



