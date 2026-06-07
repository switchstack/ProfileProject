# ProfileProject

Initial ASP.NET Core MVC framework targeting .NET 10.

## Projects

- `ProfileProject.Web`: MVC presentation layer, including the root application and the Profiles and Institutions areas.
- `ProfileProject.Services`: Business-logic boundary. Controllers will depend on services rather than implementing business rules.
- `ProfileProject.DataAccess`: Persistence boundary. Services will call data accessor classes rather than accessing persistence directly.

The dependency direction is `Web -> Services -> DataAccess`.

## Current Scope

The application currently provides placeholder landing pages at:

- `/`
- `/Profiles`
- `/Institutions`

Authentication, authorization, profile and institution UI behavior, and the
home-page activity feed are intentionally deferred to later work items.

## Database

The data-access layer uses Dapper and SQL Server. Deployment scripts and their
required order are documented in `database/README.md`.

The committed appsettings files contain an empty
`ConnectionStrings:ProfileProject` setting so credentials are never committed.
Supply it with user secrets for local development:

```shell
dotnet user-secrets init --project src/ProfileProject.Web
dotnet user-secrets set "ConnectionStrings:ProfileProject" \
  "Server=localhost;Database=ProfileProject;User ID=...;Password=...;Encrypt=True;TrustServerCertificate=True" \
  --project src/ProfileProject.Web
```

Production deployments should set `ConnectionStrings__ProfileProject` through
the environment's managed secret store.

## Run

```shell
dotnet build ProfileProject.slnx
dotnet run --project src/ProfileProject.Web
```
