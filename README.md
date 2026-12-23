
# MyTrack

> A personal enterprise productivity platform built to learn modern full-stack software development using the latest Microsoft technologies.

---

## Overview

MyTrack is a personal productivity and work management application designed to simulate a real-world enterprise software project.

The goal of this project is not only to build a useful application for tracking daily work, payroll, reports, and personal productivity, but also to gain hands-on experience with enterprise software architecture, best practices, cloud infrastructure, and modern development workflows.

MyTrack has evolved from a local development project into a cloud-deployed full-stack application with separate Development (DEV) and Production (PROD) environments, automated testing, containerization, and CI/CD pipelines.

This repository will continue to evolve through multiple development stages, with each stage focusing on a different aspect of enterprise application development.

---

# Live Application

| Environment | Application | Status |
|-------------|-------------|--------|
| DEV | [Launch DEV Application](https://mytrack-ui-dev.onrender.com) | 🟢 Deployed |
| ACC | Not Available | ⏸️ On Hold |
| PROD | [Launch PROD Application](https://mytrack-web-prod.onrender.com) | 🟢 Deployed |

> MyTrack currently uses free-tier cloud infrastructure. The backend may take additional time to respond to the first request after a period of inactivity.

---

# Objectives

The primary objectives of MyTrack are to:

- Track daily work activities
- Generate daily, weekly, and monthly summaries
- Calculate payroll, taxes, and take-home pay
- Produce reports and dashboards
- Learn enterprise application architecture
- Practice clean code principles
- Implement authentication and authorization
- Learn GitHub workflows and CI/CD
- Learn relational database design and migrations
- Learn Docker and containerization
- Understand cloud infrastructure and deployment
- Maintain separate application environments
- Implement automated testing
- Build a complete production-style web application from scratch

---

# Application Features

## Work Management

- Daily work log
- Task tracking
- Ticket management
- Project tracking
- Time tracking
- Notes and learnings
- Daily accomplishments

---

## Reports

- Daily Summary
- Weekly Summary
- Monthly Summary
- Project Reports
- Time Reports
- Productivity Dashboard

---

## Payroll

- Hourly Pay
- Salary Support
- Gross Pay Calculation
- Tax Estimation
- Take Home Pay
- Monthly Payroll Reports
- Payroll Settings

---

## Dashboard

- Productivity Overview
- Recent Activities
- Charts
- Statistics
- Goals
- Progress Tracking

---

## Authentication and Authorization

- User Registration
- User Login
- JWT Authentication
- Protected API Endpoints
- User-Specific Data Management
- Authentication and Authorization Middleware

---

## Future Enhancements

- AI-powered work summaries
- Calendar integration
- Email reminders
- File attachments
- Advanced notifications
- Mobile responsive UI improvements
- Dark mode
- Export to PDF/Excel
- Advanced reporting
- Performance optimization
- Application monitoring
- Acceptance environment deployment
- Azure deployment
- Custom domain configuration
- Mobile application

---

# Technology Stack

| Layer | Technology |
|-------|------------|
| Framework | .NET 10 |
| Backend | ASP.NET Core Web API |
| Backend Language | C# |
| Frontend | Angular |
| Frontend Language | TypeScript |
| Database | PostgreSQL |
| Database Hosting | Neon |
| Database Driver | Npgsql |
| ORM | Entity Framework Core |
| Authentication | ASP.NET Core Identity / JWT |
| Testing | xUnit |
| API Documentation | Swagger / OpenAPI |
| Containerization | Docker |
| Container Development | Docker Desktop / WSL2 |
| Backend Hosting | Render Web Services |
| Frontend Hosting | Render Static Sites |
| Source Control | Git / GitHub |
| Continuous Integration | GitHub Actions |
| Continuous Deployment | Render |
| Documentation | Markdown |
| Architecture Diagrams | Mermaid |
| Development IDE | Visual Studio / Visual Studio Code |

---

# Solution Architecture

MyTrack follows a layered enterprise application architecture that separates business logic, infrastructure, API endpoints, shared contracts, frontend components, and automated tests.

```text
MyTrack
│
├── MyTrack.Api
├── MyTrack.Application
├── MyTrack.Domain
├── MyTrack.Infrastructure
├── MyTrack.Contracts
├── MyTrack.Shared
├── MyTrack.Tests
├── MyTrack.UI
│
└── MyTrack.slnx
```

## Project Responsibilities

| Project | Responsibility |
|---------|----------------|
| MyTrack.Api | API endpoints, middleware, authentication, dependency injection, and application configuration |
| MyTrack.Application | Application services, business workflows, and use cases |
| MyTrack.Domain | Domain entities and core business models |
| MyTrack.Infrastructure | Database access, Entity Framework Core, repositories, and migrations |
| MyTrack.Contracts | Request models, response models, and application contracts |
| MyTrack.Shared | Shared utilities, constants, and reusable components |
| MyTrack.Tests | Automated unit and integration tests |
| MyTrack.UI | Angular frontend and user interface |

Each project maintains its own documentation describing its responsibilities and implementation details.

---

# Application Architecture

```mermaid
flowchart TD
    User[Application User]
    UI[Angular Frontend]
    API[ASP.NET Core Web API]
    Auth[Authentication and Authorization]
    Application[Application Layer]
    Domain[Domain Layer]
    Infrastructure[Infrastructure Layer]
    EF[Entity Framework Core]
    DB[(PostgreSQL Database)]

    User --> UI
    UI --> API
    API --> Auth
    API --> Application
    Application --> Domain
    Application --> Infrastructure
    Infrastructure --> EF
    EF --> DB
```

---

# Repository Structure

```text
MyTrack/
│
├── .github/
│   └── workflows/
│       ├── dev-ci.yml
│       └── prod-ci.yml
│
├── .githooks/
│   └── pre-push
│
├── scripts/
│   └── validate-local.ps1
│
├── MyTrack/
│   ├── MyTrack.Api/
│   ├── MyTrack.Application/
│   ├── MyTrack.Domain/
│   ├── MyTrack.Infrastructure/
│   ├── MyTrack.Contracts/
│   ├── MyTrack.Shared/
│   ├── MyTrack.Tests/
│   ├── MyTrack.UI/
│   └── MyTrack.slnx
│
├── docs/
├── Dockerfile
├── .dockerignore
├── .gitignore
├── .gitattributes
├── README.md
└── CHANGELOG.md
```

---

# Application Environments

MyTrack follows a multi-environment deployment strategy.

Each deployed environment has its own application configuration, frontend, backend, database, and deployment lifecycle.

| Environment | Purpose | Status |
|-------------|---------|--------|
| LOCAL | Application development and debugging | Available |
| DEV | Development deployment and feature validation | Deployed |
| ACC | Acceptance testing before production releases | On Hold |
| PROD | Production application | Deployed |

The ACC environment is reserved for future implementation.

---

# Live Environment URLs

## Development Environment (DEV)

| Service | URL |
|---------|-----|
| Frontend | [DEV Application](https://mytrack-ui-dev.onrender.com) |
| Backend | [DEV Backend](https://mytrack-8fea.onrender.com) |
| API Base URL | https://mytrack-8fea.onrender.com/api |
| Swagger | [DEV Swagger](https://mytrack-8fea.onrender.com/swagger) |
| Health Check | [DEV Health Check](https://mytrack-8fea.onrender.com/health) |
| Environment Check | [DEV Environment](https://mytrack-8fea.onrender.com/environment) |
| Git Branch | dev-main |
| Database | mytrack-dev |

---

## Acceptance Environment (ACC)

| Service | Status |
|---------|--------|
| Frontend | Not Deployed |
| Backend | Not Deployed |
| Database | Not Configured |
| Git Branch | Not Configured |
| CI/CD | Not Configured |
| Status | On Hold |

---

## Production Environment (PROD)

| Service | URL |
|---------|-----|
| Frontend | [PROD Application](https://mytrack-web-prod.onrender.com) |
| Backend | [PROD Backend](https://mytrack-ui-prod.onrender.com) |
| API Base URL | https://mytrack-ui-prod.onrender.com/api |
| Swagger | Disabled |
| Health Check | [PROD Health Check](https://mytrack-ui-prod.onrender.com/health) |
| Environment Check | [PROD Environment](https://mytrack-ui-prod.onrender.com/environment) |
| Git Branch | main |
| Database | mytrack-prod |

> The backend root URL and API base URL may return HTTP 404 because the backend exposes specific API endpoints rather than a default landing page.

---

# Cloud Infrastructure

MyTrack uses GitHub for source control and continuous integration, Render for application hosting, and Neon for PostgreSQL database hosting.

## Cloud Platform URLs

| Platform | Purpose | URL |
|----------|---------|-----|
| GitHub | Source Code Repository | [MyTrack Repository](https://github.com/Avlikhit/MyTrack) |
| GitHub Actions | CI/CD Pipelines | [GitHub Actions](https://github.com/Avlikhit/MyTrack/actions) |
| GitHub Pull Requests | Code Review and Releases | [Pull Requests](https://github.com/Avlikhit/MyTrack/pulls) |
| GitHub Issues | Issue and Feature Tracking | [GitHub Issues](https://github.com/Avlikhit/MyTrack/issues) |
| GitHub Settings | Repository Configuration | [Repository Settings](https://github.com/Avlikhit/MyTrack/settings) |
| Render | Application Hosting | [Render Dashboard](https://dashboard.render.com/) |
| Neon | PostgreSQL Database Hosting | [Neon Console](https://console.neon.tech/) |
| Docker | Containerization | [Docker](https://www.docker.com/) |

---

# Cloud Deployment Architecture

```mermaid
flowchart TD
    Developer[Developer]
    DEVBranch[GitHub dev-main Branch]
    MainBranch[GitHub main Branch]

    Developer --> DEVBranch

    subgraph DEV[Development Environment]
        DEVCI[DEV CI Pipeline]
        DEVUI[Render DEV Frontend]
        DEVAPI[Render DEV Backend]
        DEVDB[(Neon DEV Database)]

        DEVCI --> DEVUI
        DEVCI --> DEVAPI
        DEVUI --> DEVAPI
        DEVAPI --> DEVDB
    end

    subgraph PROD[Production Environment]
        PRODCI[PROD CI Pipeline]
        PRODUI[Render PROD Frontend]
        PRODAPI[Render PROD Backend]
        PRODDB[(Neon PROD Database)]

        PRODCI --> PRODUI
        PRODCI --> PRODAPI
        PRODUI --> PRODAPI
        PRODAPI --> PRODDB
    end

    DEVBranch --> DEVCI
    DEVBranch --> PR[Pull Request]
    PR --> PRValidation[Pull Request Validation]
    PRValidation --> MainBranch
    MainBranch --> PRODCI
```

---

# Environment Configuration

| Configuration | DEV | PROD |
|---------------|-----|------|
| Environment Name | Development | Production |
| Git Branch | dev-main | main |
| Backend Framework | .NET 10 | .NET 10 |
| Backend Runtime | Docker | Docker |
| Backend Hosting | Render Web Service | Render Web Service |
| Frontend Framework | Angular | Angular |
| Frontend Hosting | Render Static Site | Render Static Site |
| Angular Build Configuration | cloud-dev | cloud-prod |
| Database Provider | Neon | Neon |
| Database Engine | PostgreSQL | PostgreSQL |
| Database Name | mytrack-dev | mytrack-prod |
| Backend Port | 8080 | 8080 |
| Swagger | Enabled | Disabled |
| HTTPS | Enabled | Enabled |
| Deployment Strategy | CI-Gated | CI-Gated |

---

# Render Hosting

Render is used to host both the Angular frontend and the ASP.NET Core backend.

Dashboard: https://dashboard.render.com/

## Backend Services

| Configuration | DEV | PROD |
|---------------|-----|------|
| Service Name | MyTrack | mytrack-ui-prod |
| Service Type | Web Service | Web Service |
| Runtime | Docker | Docker |
| Git Branch | dev-main | main |
| Dockerfile Path | ./Dockerfile | ./Dockerfile |
| Application Port | 8080 | 8080 |
| Health Check Path | /health | /health |
| Instance Type | Free | Free |
| Auto-Deploy Strategy | After CI Checks Pass | After CI Checks Pass |

> The production backend service is named mytrack-ui-prod in Render, despite being the backend API service.

## Backend Environment Variables

| Variable | DEV | PROD |
|----------|-----|------|
| ASPNETCORE_ENVIRONMENT | Development | Production |
| ASPNETCORE_HTTP_PORTS | 8080 | 8080 |
| PORT | 8080 | 8080 |
| ConnectionStrings__DefaultConnection | DEV Neon Connection String | PROD Neon Connection String |
| JwtSettings__SecretKey | DEV JWT Secret | PROD JWT Secret |
| Cors__AllowedOrigins__0 | Configured Allowed Origin | PROD Frontend URL |

Sensitive values are configured directly in Render and are not stored in the source code repository.

---

## Frontend Services

| Configuration | DEV | PROD |
|---------------|-----|------|
| Service Name | mytrack-ui-dev | mytrack-web-prod |
| Service Type | Static Site | Static Site |
| Git Branch | dev-main | main |
| Node.js Version | 24 | 24 |
| Root Directory | MyTrack/MyTrack.UI | MyTrack/MyTrack.UI |
| Publish Directory | dist/MyTrack.UI/browser | dist/MyTrack.UI/browser |
| Build Configuration | cloud-dev | cloud-prod |
| Auto-Deploy Strategy | After CI Checks Pass | After CI Checks Pass |

### DEV Build Command

```bash
npm ci && npm run build -- --configuration=cloud-dev
```

### PROD Build Command

```bash
npm ci && npm run build -- --configuration=cloud-prod
```

### Angular Routing Configuration

Angular client-side routing requires the following rewrite rule in Render.

| Source | Destination | Action |
|--------|-------------|--------|
| /* | /index.html | Rewrite |

This allows users to refresh Angular application routes without receiving HTTP 404 errors.

### CORS Configuration

Cross-Origin Resource Sharing (CORS) controls which frontend applications are permitted to communicate with the backend API.

| Environment | Allowed Frontend Origin |
|-------------|-------------------------|
| Local | http://localhost:4200 |
| DEV | https://mytrack-ui-dev.onrender.com |
| PROD | https://mytrack-web-prod.onrender.com |

DEV permits local development access where configured. PROD should only permit approved production origins.

---

# Neon PostgreSQL Database

MyTrack originally used SQL Server and was migrated to PostgreSQL to support cloud database hosting using Neon.

Neon provides managed PostgreSQL databases for the Development and Production environments.

Dashboard: https://console.neon.tech/

## Database Configuration

| Configuration | DEV | PROD |
|---------------|-----|------|
| Neon Project | MyTrack-Dev | MyTrack-Prod |
| Neon Branch | development | main |
| Database Name | mytrack-dev | mytrack-prod |
| Database Engine | PostgreSQL | PostgreSQL |
| Cloud Provider | AWS | AWS |
| Region | US East (N. Virginia) | US East (N. Virginia) |
| Database Driver | Npgsql | Npgsql |
| ORM | Entity Framework Core | Entity Framework Core |
| Migration Strategy | EF Core Migrations | EF Core Migrations |
| Hosting Plan | Free | Free |

## Database Architecture

```mermaid
flowchart LR
    DEVAPI[DEV Backend] --> DEVDB[(MyTrack DEV Database)]
    PRODAPI[PROD Backend] --> PRODDB[(MyTrack PROD Database)]
    CI[GitHub Actions] --> TESTDB[(Temporary Test Database)]
```

Development, Production, and CI test databases are designed to remain isolated from each other.

## Database Tables

| Table | Purpose |
|-------|---------|
| Users | Application user information |
| Projects | Project information |
| WorkLogs | Daily work activities |
| PayInformations | User pay information |
| PayrollSettings | Payroll configuration |
| NotificationSettings | User notification preferences |
| __EFMigrationsHistory | Entity Framework Core migration history |

## Database Migration History

| Migration | Status |
|-----------|--------|
| Original SQL Server Migrations | Archived |
| PostgreSQL Initial Migration | Completed |
| DEV Database Migration | Completed |
| PROD Database Migration | Completed |

Initial PostgreSQL migration:

```text
20261219033928_InitialPostgreSQL
```

Future database schema changes will be managed using Entity Framework Core migrations.

Migration of the original SQL Server application data is separate from database schema migration and has not been verified.

---

# Local Development

## Prerequisites

Install the following tools before running MyTrack locally.

| Tool | Purpose | Download |
|------|---------|----------|
| Git | Source control | https://git-scm.com/ |
| .NET 10 SDK | Backend development | https://dotnet.microsoft.com/download |
| Node.js 24 | Angular development | https://nodejs.org/ |
| Visual Studio | Backend development IDE | https://visualstudio.microsoft.com/ |
| Visual Studio Code | Frontend development IDE | https://code.visualstudio.com/ |
| Docker Desktop | Container development | https://www.docker.com/products/docker-desktop/ |
| WSL2 | Linux container support on Windows | https://learn.microsoft.com/windows/wsl/ |
| Neon Account | PostgreSQL database access | https://neon.tech/ |

Docker Desktop and WSL2 are required for local Docker testing, but are not required for running the backend directly using the .NET SDK.

---

## Clone the Repository

Open PowerShell and execute:

```powershell
cd C:\Projects

git clone https://github.com/Avlikhit/MyTrack.git

cd MyTrack

git switch dev-main

git pull origin dev-main
```

---

## Verify Installed Tools

```powershell
git --version

dotnet --version

node --version

npm.cmd --version

docker --version
```

---

## Restore Backend Dependencies

Run from the repository root:

```powershell
dotnet restore MyTrack/MyTrack.slnx
```

This downloads the NuGet packages required by the backend solution.

---

## Build the Backend

```powershell
dotnet build MyTrack/MyTrack.slnx --configuration Release --no-restore -m:1
```

This compiles the backend solution and validates the C# source code.

---

## Configure Local Application Secrets

Navigate to the API project:

```powershell
cd MyTrack/MyTrack.Api
```

Initialize .NET User Secrets if they have not already been initialized:

```powershell
dotnet user-secrets init
```

Configure the development database connection:

```powershell
dotnet user-secrets set "ConnectionStrings:DefaultConnection" "YOUR_DEV_DATABASE_CONNECTION_STRING"
```

Configure the JWT secret:

```powershell
dotnet user-secrets set "JwtSettings:SecretKey" "YOUR_SECURE_JWT_SECRET"
```

Replace the placeholder values with valid development credentials.

Never use production database credentials for routine local development.

---

## Run the Backend

From the API project directory:

```powershell
dotnet run --launch-profile https
```

Use the Development launch profile defined in launchSettings.json. If the profile name differs, select the appropriate Development profile.

### Local Backend URLs

| Service | URL |
|---------|-----|
| DEV Backend | https://localhost:7023 |
| DEV Swagger | https://localhost:7023/swagger |
| DEV Health Check | https://localhost:7023/health |
| ACC Backend | https://localhost:7024 |
| PROD Backend | https://localhost:7025 |

The ACC and PROD URLs represent local launch configurations, not cloud deployments.

---

## Run the Angular Frontend

Open a separate PowerShell terminal.

```powershell
cd C:\Projects\MyTrack\MyTrack\MyTrack.UI

npm.cmd ci

npm.cmd start
```

Open the application in a browser:

http://localhost:4200

The backend and frontend must both be running for full application functionality.

The Angular local environment must point to the appropriate local backend API.

---

## Run Automated Tests

From the repository root:

```powershell
dotnet test MyTrack/MyTrack.slnx
```

Ensure the test database and required test configuration are available before executing integration tests.

---

## Build Angular for DEV

```powershell
cd C:\Projects\MyTrack\MyTrack\MyTrack.UI

npm.cmd run build -- --configuration=cloud-dev
```

## Build Angular for PROD

```powershell
npm.cmd run build -- --configuration=cloud-prod
```

---

# Docker Containerization

The MyTrack backend is containerized using Docker.

The Dockerfile is maintained at the Git repository root.

## Build Docker Image

```powershell
cd C:\Projects\MyTrack

docker build -t mytrack-api:local .
```

## Run Docker Container

```powershell
docker run --rm -p 8080:8080 --env-file .env.local mytrack-api:local
```

The local environment file must contain the required application configuration, including the development database connection and JWT secret.

The environment file must not be committed to GitHub.

## Local Docker Health Check

http://localhost:8080/health

Docker is also used by Render to build and deploy the backend application.

---

# GitHub Branching Strategy

MyTrack follows an environment-based branching strategy.

| Branch | Purpose | Deployment |
|--------|---------|------------|
| dev-main | Active development | DEV |
| main | Production releases | PROD |

## Development Branch

All regular development activities should take place on the dev-main branch.

Responsibilities include:

- Feature development
- Bug fixes
- Code improvements
- Automated testing
- Documentation updates
- Development environment deployment

## Production Branch

The main branch represents the production release branch.

Changes should be promoted from dev-main to main through a pull request after successful development validation.

Direct production changes should be avoided.

---

# Continuous Integration and Continuous Deployment

MyTrack uses GitHub Actions for Continuous Integration (CI) and Render for Continuous Deployment (CD).

## GitHub Actions Workflows

| Workflow | File | Trigger |
|----------|------|---------|
| DEV CI | .github/workflows/dev-ci.yml | Push to dev-main |
| Pull Request Validation | .github/workflows/dev-ci.yml | Pull request targeting main |
| PROD CI | .github/workflows/prod-ci.yml | Push to main |

GitHub Actions Dashboard:

https://github.com/Avlikhit/MyTrack/actions

---

## CI Pipeline Responsibilities

### Backend Validation

- Install the .NET SDK
- Restore NuGet dependencies
- Build the backend solution
- Start an isolated PostgreSQL test database
- Configure test application secrets
- Apply Entity Framework Core migrations
- Execute automated backend tests
- Generate test result artifacts

### Frontend Validation

- Install Node.js
- Restore npm dependencies
- Build the Angular application
- Validate the environment-specific Angular configuration

### Docker Validation

- Build the backend Docker image
- Validate the Dockerfile
- Verify container build compatibility

---

## CI Test Database

GitHub Actions uses a temporary PostgreSQL service for automated integration testing.

| Configuration | Value |
|---------------|-------|
| Database Engine | PostgreSQL |
| PostgreSQL Version | 17 |
| Database Name | mytrack_test |
| Database Host | localhost |
| Database Port | 5432 |
| Database Lifecycle | Temporary |
| Database Migration | Entity Framework Core |

The CI database is designed to be isolated from the live Neon DEV and PROD databases.

---

## CI/CD Deployment Workflow

```mermaid
flowchart TD
    A[Develop Changes Locally]
    B[Commit and Push to dev-main]
    C[DEV CI Validation]
    D{CI Passed?}
    E[Fix Issues]
    F[Deploy DEV]
    G[Validate DEV Application]
    H[Create Pull Request to main]
    I[Pull Request Validation]
    J{Validation Passed?}
    K[Review and Merge]
    L[PROD CI Validation]
    M{CI Passed?}
    N[Deploy PROD]
    O[Production Smoke Testing]
    P[Investigate Failure]

    A --> B
    B --> C
    C --> D
    D -->|No| E
    E --> A
    D -->|Yes| F
    F --> G
    G --> H
    H --> I
    I --> J
    J -->|No| E
    J -->|Yes| K
    K --> L
    L --> M
    M -->|Yes| N
    M -->|No| P
    N --> O
```

---

## Automatic Deployment Strategy

Render automatic deployments are intended to follow the CI validation process.

| Event | Expected Result |
|-------|-----------------|
| Push to dev-main | DEV CI starts |
| DEV CI passes | DEV deployment starts |
| DEV CI fails | DEV deployment is blocked |
| Pull request created | PR validation starts |
| Pull request validation fails | Issues must be resolved before merging |
| Pull request merged into main | PROD CI starts |
| PROD CI passes | PROD deployment starts |
| PROD CI fails | PROD deployment is blocked |

CI-gated deployment behavior must be verified before relying on it as a production release safeguard.

Mandatory pull request checks and branch protection are planned improvements.

---

# Regular Development Workflow

## Step 1 - Switch to Development Branch

```powershell
git switch dev-main

git pull origin dev-main
```

## Step 2 - Develop and Test Changes

Implement the required feature, bug fix, or improvement.

Build and test the application locally.

## Step 3 - Validate Changes Locally

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\validate-local.ps1
```

This script provides optional local validation before pushing changes.

## Step 4 - Commit Changes

```powershell
git status

git add .

git commit -m "Describe the implemented changes"
```

Review the files being committed to ensure that no sensitive configuration or credentials are included.

## Step 5 - Push Changes

```powershell
git push origin dev-main
```

## Step 6 - Monitor GitHub Actions

Open:

https://github.com/Avlikhit/MyTrack/actions

Verify that the DEV CI pipeline completes successfully.

## Step 7 - Validate DEV Deployment

Open:

https://mytrack-ui-dev.onrender.com

Verify the implemented functionality.

## Step 8 - Create Pull Request

Create a pull request with:

```text
Base Branch: main
Compare Branch: dev-main
```

Review the changes and verify the pull request validation results.

## Step 9 - Merge Pull Request

Merge the pull request after successful validation and review.

## Step 10 - Validate Production Deployment

Monitor GitHub Actions and Render.

Open:

https://mytrack-web-prod.onrender.com

Perform production smoke testing after deployment.

---

# Application Configuration and Secrets

MyTrack maintains separate configuration and secrets for each environment.

| Configuration | Storage Location |
|---------------|------------------|
| Local Database Connection | .NET User Secrets |
| Local JWT Secret | .NET User Secrets |
| DEV Database Connection | Render DEV Environment Variables |
| DEV JWT Secret | Render DEV Environment Variables |
| PROD Database Connection | Render PROD Environment Variables |
| PROD JWT Secret | Render PROD Environment Variables |
| CI JWT Secret | GitHub Actions Secrets |
| Angular API URLs | Angular Environment Files |
| Non-Sensitive Backend Configuration | appsettings.json |

## Security Guidelines

- Never commit database passwords to GitHub.
- Never commit JWT secrets to GitHub.
- Never expose production credentials in screenshots or logs.
- Use separate credentials for DEV and PROD.
- Use a separate JWT secret for automated testing.
- Use HTTPS for cloud application communication.
- Restrict production CORS origins.
- Rotate exposed credentials immediately.
- Keep local environment files outside source control.
- Review application dependencies regularly.

---

# Health Monitoring

The backend exposes health check and environment information endpoints.

## DEV Health Check

https://mytrack-8fea.onrender.com/health

## PROD Health Check

https://mytrack-ui-prod.onrender.com/health

Expected healthy response:

```text
Healthy
```

The health check is configured to validate application health and database connectivity.

## Environment Verification

DEV:

https://mytrack-8fea.onrender.com/environment

PROD:

https://mytrack-ui-prod.onrender.com/environment

Expected production environment response:

```json
{
  "aspNetEnvironment": "Production",
  "configuredEnvironment": "Production"
}
```

Dedicated uptime monitoring and automated alerting are planned improvements.

---

# Infrastructure Cost

MyTrack currently uses free-tier infrastructure for personal learning and application development.

| Service | Plan |
|---------|------|
| GitHub Repository | Free |
| GitHub Actions | Included Usage Allowance |
| Render DEV Backend | Free |
| Render DEV Frontend | Free |
| Render PROD Backend | Free |
| Render PROD Frontend | Free |
| Neon DEV Database | Free |
| Neon PROD Database | Free |

## Estimated Infrastructure Cost

```text
$0 per month within applicable free-tier usage limits.
```

## Free-Tier Considerations

- Backend services may experience cold starts.
- Database compute resources may suspend during inactivity.
- Storage and bandwidth limits may apply.
- GitHub Actions usage limits may apply.
- Hosting providers may change their pricing and free-tier policies.
- Paid infrastructure may be required as application usage increases.

---

# Project Roadmap

| Stage | Status |
|-------|--------|
| Stage 1 - Solution Setup | ✅ Completed |
| Stage 2 - Enterprise Architecture | ✅ Completed |
| Stage 3 - Database Design | ✅ Completed |
| Stage 4 - Work Log Module | ✅ Completed |
| Stage 5 - Payroll Module | ✅ Completed |
| Stage 6 - Reports | ✅ Completed |
| Stage 7 - Authentication | ✅ Completed |
| Stage 8 - Automated Testing | ✅ Completed |
| Stage 9 - Angular Frontend | ✅ Completed |
| Stage 10 - Local Application Validation | ✅ Completed |
| Stage 11 - Docker Containerization | ✅ Completed |
| Stage 12 - PostgreSQL Migration | ✅ Completed |
| Stage 13 - Neon Database Configuration | ✅ Completed |
| Stage 14 - DEV Backend Deployment | ✅ Completed |
| Stage 15 - DEV Frontend Deployment | ✅ Completed |
| Stage 16 - DEV Functional Testing | ✅ Completed |
| Stage 17 - GitHub Actions CI | ✅ Configured |
| Stage 18 - Pull Request Validation | ✅ Configured |
| Stage 19 - PROD Backend Deployment | ✅ Completed |
| Stage 20 - PROD Frontend Deployment | ✅ Completed |
| Stage 21 - CI-Gated Deployment Verification | 🔄 Pending |
| Stage 22 - PROD Functional Testing | 🔄 Pending |
| Stage 23 - Security Hardening | ⏳ Planned |
| Stage 24 - Dependency Vulnerability Resolution | ⏳ Planned |
| Stage 25 - GitHub Branch Protection | ⏳ Planned |
| Stage 26 - Monitoring and Alerting | ⏳ Planned |
| Stage 27 - Database Backup and Recovery | ⏳ Planned |
| Stage 28 - Deployment Rollback Strategy | ⏳ Planned |
| Stage 29 - ACC Environment Deployment | ⏸️ On Hold |
| Stage 30 - Advanced Features and Enhancements | ⏳ Planned |

---

# Development Philosophy

This project is being developed using enterprise software development practices.

Every feature should follow the same lifecycle.

1. Planning
2. Requirements Analysis
3. Design
4. Development
5. Documentation
6. Unit Testing
7. Integration Testing
8. Local Validation
9. Git Commit
10. Continuous Integration
11. DEV Deployment
12. Functional Testing
13. Code Review
14. Pull Request
15. Merge
16. PROD Deployment
17. Production Validation
18. Maintenance

The goal is to learn not only how to build software, but also how enterprise software is designed, documented, tested, deployed, secured, monitored, and maintained.

---

# Documentation

Project documentation is organized into multiple levels.

## Repository Documentation

- README.md
- CHANGELOG.md
- docs/

## Technical Documentation

Detailed technical documentation covers:

- Local development setup
- Backend architecture
- Frontend architecture
- Database design
- PostgreSQL migration
- Entity Framework Core migrations
- Authentication and authorization
- Docker configuration
- Neon database configuration
- Render backend deployment
- Render frontend deployment
- GitHub Actions configuration
- CI/CD workflows
- Environment management
- Troubleshooting
- Production readiness

## Project Documentation

Each project within the solution maintains its own README explaining:

- Purpose
- Responsibilities
- Dependencies
- Architecture
- Folder Structure
- Implementation Details
- Best Practices
- Future Enhancements

## Documentation Guidelines

Documentation should be updated whenever changes are made to:

- Application architecture
- Database schema
- API endpoints
- Application configuration
- Environment variables
- Infrastructure
- Deployment processes
- CI/CD pipelines
- Application features

---

# Troubleshooting

## Application Takes Time to Load

Render free-tier backend services may become inactive after periods without requests.

The first request may take longer while the backend starts.

## Angular Page Refresh Returns 404

Verify that the following rewrite rule is configured in Render:

```text
Source: /*
Destination: /index.html
Action: Rewrite
```

## Frontend Cannot Connect to Backend

Verify:

- Angular API base URL
- Backend deployment status
- Backend health endpoint
- CORS allowed origins
- HTTPS configuration

## Database Connection Failure

Verify:

- Neon database availability
- Database connection string
- Database username and password
- Database name
- SSL configuration
- Render environment variables
- Local User Secrets

## GitHub Actions Pipeline Failure

Open the GitHub Actions dashboard and inspect the failed workflow.

Review:

- Backend build logs
- Automated test logs
- Database migration logs
- Angular build logs
- Docker build logs
- Test result artifacts

Resolve the issue in dev-main before promoting changes to production.

## PowerShell Blocks npm Commands

Use:

```powershell
npm.cmd ci

npm.cmd start
```

Instead of:

```powershell
npm ci

npm start
```

This avoids issues caused by PowerShell script execution restrictions.

---

# Current Status

| Attribute | Status |
|-----------|--------|
| Project Name | MyTrack |
| Project Type | Enterprise Learning and Personal Productivity |
| Application Architecture | Layered Architecture |
| Backend | ASP.NET Core Web API |
| Frontend | Angular |
| Database | PostgreSQL |
| Database Hosting | Neon |
| Application Hosting | Render |
| Containerization | Docker |
| Source Control | GitHub |
| Continuous Integration | GitHub Actions |
| Continuous Deployment | Render |
| DEV Environment | Deployed |
| ACC Environment | On Hold |
| PROD Environment | Deployed |
| DEV Functional Testing | Completed |
| PROD Functional Testing | Pending |
| Infrastructure Setup | Completed |
| Production Hardening | Planned |
| Current Development Stage | Cloud Deployment and Production Validation |

## Production Readiness

MyTrack has successfully completed its initial cloud infrastructure setup and deployment phase.

The application is available in separate Development and Production environments with independent databases, automated CI validation, and configured deployment workflows.

The application is ready for controlled production testing.

Additional security hardening, dependency vulnerability resolution, operational monitoring, database recovery planning, and production functional testing will be addressed as separate development activities before unrestricted production use.

---

# Quick Links

## Applications

- [DEV Application](https://mytrack-ui-dev.onrender.com)
- [PROD Application](https://mytrack-web-prod.onrender.com)

## Backend Services

- [DEV Backend](https://mytrack-8fea.onrender.com)
- [PROD Backend](https://mytrack-ui-prod.onrender.com)
- [DEV Swagger](https://mytrack-8fea.onrender.com/swagger)
- [DEV Health Check](https://mytrack-8fea.onrender.com/health)
- [PROD Health Check](https://mytrack-ui-prod.onrender.com/health)

## Infrastructure

- [GitHub Repository](https://github.com/Avlikhit/MyTrack)
- [GitHub Actions](https://github.com/Avlikhit/MyTrack/actions)
- [GitHub Pull Requests](https://github.com/Avlikhit/MyTrack/pulls)
- [Render Dashboard](https://dashboard.render.com/)
- [Neon Console](https://console.neon.tech/)

## Technology Documentation

- [.NET Documentation](https://learn.microsoft.com/dotnet/)
- [ASP.NET Core Documentation](https://learn.microsoft.com/aspnet/core/)
- [Entity Framework Core Documentation](https://learn.microsoft.com/ef/core/)
- [Angular Documentation](https://angular.dev/)
- [PostgreSQL Documentation](https://www.postgresql.org/docs/)
- [Npgsql Documentation](https://www.npgsql.org/)
- [Docker Documentation](https://docs.docker.com/)
- [GitHub Actions Documentation](https://docs.github.com/actions)
- [Render Documentation](https://render.com/docs)
- [Neon Documentation](https://neon.tech/docs)

---

# License

This project is intended for personal learning and educational purposes.

---

# Project Vision

MyTrack is more than a personal productivity application.

It is a continuous learning platform designed to provide practical experience in the complete enterprise software development lifecycle, from requirements gathering and application architecture to development, testing, cloud deployment, security, and production maintenance.

The project will continue to evolve as new technologies, development practices, and enterprise architecture concepts are explored.

---

**MyTrack — Learn. Build. Deploy. Improve.**
