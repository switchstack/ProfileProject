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

Authentication, authorization, persistence, profile and institution behavior, and the home-page activity feed are intentionally deferred to later work items.

## Run

```shell
dotnet build ProfileProject.slnx
dotnet run --project src/ProfileProject.Web
```
