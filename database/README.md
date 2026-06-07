# Database deployment

The application uses SQL Server through Dapper. Profiles and institutions are
independent aggregates; no relationship is created between them.

## Deployment order

Run scripts against the target database in this order:

1. `Migrations/001_CreateProfileTables.sql`
2. `Migrations/002_CreateInstitutionTable.sql`
3. `StoredProcedures/001_ProfileProcedures.sql`
4. `StoredProcedures/002_InstitutionProcedures.sql`

The migration scripts create missing tables and indexes in transactions. Stored
procedures use `CREATE OR ALTER` and can be safely redeployed. Future schema
changes must be added as new, sequential migration scripts rather than changing
a migration that has already been deployed.

With `sqlcmd`, each script can be applied as follows:

```shell
sqlcmd -S "$SQLSERVER_HOST" -d ProfileProject -G \
  -i database/Migrations/001_CreateProfileTables.sql
```

Use the authentication flags required by the deployment environment. Do not put
credentials in these scripts.

## Rollback

`Rollback/001_DropDataAccessObjects.sql` removes all objects and data introduced
by these migrations. It is intended only for empty development/test databases.
For environments containing retained data, back up the database and deploy a
new forward migration that reverses the specific change.
