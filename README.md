# HealthTrack

A fitness and health journal for **clients**, **trainers** and **admins**, built with ASP.NET Core 8 MVC and PostgreSQL.

**Live:** https://healthtrack-mw4l.onrender.com

## Roles

| Role | What they do |
| --- | --- |
| **Client** | Log workouts, meals and weight; track BMI and progress charts; follow assigned plans; book consultations; export data as PDF/CSV. |
| **Trainer** | Build workout and diet plans, publish availability, manage appointments, review check-ins and give feedback. |
| **Admin** | Manage users, assign clients to trainers, send broadcasts, view reports and audit logs, configure security settings. |

## Screenshot

![Admin dashboard](docs/screenshots/admin-dashboard.png)

## Tech stack

ASP.NET Core 8 MVC · ASP.NET Core Identity (with 2FA) · EF Core 8 + PostgreSQL · QuestPDF · Chart.js · Docker

## Run locally

Requires the .NET 8 SDK and PostgreSQL.

1. Create `appsettings.Local.json` (git-ignored):

   ```json
   {
     "ConnectionStrings": {
       "DefaultConnection": "Host=localhost;Port=5432;Database=healthtrack;Username=postgres;Password=YOUR-PASSWORD"
     },
     "AdminAccount": {
       "Name": "System Administrator",
       "Email": "admin@example.com",
       "Password": "choose-a-strong-password"
     }
   }
   ```

2. Run:

   ```powershell
   dotnet run --project HealthTrack.csproj --launch-profile HealthTrack
   ```

The app opens at https://localhost:56364, applies migrations and seeds the admin account on startup. Clients register themselves; admins create trainer accounts.

## Deploy (Render + Neon, free)

1. Create a free PostgreSQL database on [Neon](https://neon.tech).
2. Create a **Docker** web service on [Render](https://render.com) from this repo.
3. Set these environment variables on Render:

   | Key | Value |
   | --- | --- |
   | `ConnectionStrings__DefaultConnection` | `Host=<host>;Database=<db>;Username=<user>;Password=<password>;SSL Mode=Require` |
   | `AdminAccount__Email`, `AdminAccount__Password`, `AdminAccount__Name` | initial admin |
   | `Email__*` | SMTP settings (optional) |

Data Protection keys are stored in the database (unencrypted), so protect backups as carefully as the data. The container runs in `Asia/Colombo` time to match `Appointments:TimeZoneId`.

## Tests

```powershell
dotnet test Tests
```

## Team

- **Baanu:** Client and Admin modules
- **Irfa:** Trainer module
