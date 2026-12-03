---
title: HealthTrack
aliases: [HealthTrack]
tags: [project, aspnet-core, academic]
status: active
version: 1.0
created: 2026-12-03
updated: 2026-12-03
repo: https://github.com/MNSBaanu/HealthTrack
author: MNS Baanu
---

> [!summary]
> Health and fitness tracking web app for clients, trainers and admins: health metrics, workout and meal logs, plans, appointments, chat, notifications and reports.

## Quick links
- [[README]]

## Tech stack
- ASP.NET Core 8 MVC, ASP.NET Core Identity
- EF Core 8 with PostgreSQL (Npgsql)
- MailKit (email), QuestPDF and ClosedXML (reports), QRCoder
- xUnit tests in `Tests/`

## Commands
- Run: `dotnet run`
- Test: `dotnet test Tests/HealthTrack.Tests.csproj`
- New migration: `dotnet ef migrations add <Name>`

## Folder structure
- `Controllers/`: MVC controllers per role and feature
- `Models/`, `Models/Data/`: entities, `HealthTrackDbContext`, seeder
- `Migrations/`: EF Core migrations
- `Services/`: app services (audit, email and so on)
- `Views/`, `wwwroot/`: UI
- `Tests/`: test project

## How it works
On startup the app applies migrations, loads saved security settings and seeds roles and the Admin account from `AdminAccount:*` config. Sensitive fields are encrypted with ASP.NET Core Data Protection, whose keys are stored in the `DataProtectionKeys` table.

## Deployment
Docker on Render (free web service) with a free Neon PostgreSQL database. Config comes from environment variables (`ConnectionStrings__DefaultConnection`, `AdminAccount__*`, `Email__*`). Steps are in [[README]].

## Open issues
- [x] Docker image builds on Render
- [x] First Render + Neon deploy (live at https://healthtrack-mw4l.onrender.com)

## Log
- 2026-12-03: Added Dockerfile, stored Data Protection keys in the database, and documented free Render + Azure SQL deployment.
- 2026-12-03: Switched database from SQL Server to PostgreSQL for free hosting on Neon; migrations rebuilt as a single InitialCreate.
- 2026-12-03: Fixed PostgreSQL quoting in index filters and check constraints; first Render + Neon deploy is live.
