/*
Destructive rollback for a new, empty environment only.
Back up retained data before running this script. Forward migrations are preferred
after the schema contains production data.
*/
SET XACT_ABORT ON;
SET NOCOUNT ON;

BEGIN TRANSACTION;

DROP PROCEDURE IF EXISTS dbo.Institution_Delete;
DROP PROCEDURE IF EXISTS dbo.Institution_Update;
DROP PROCEDURE IF EXISTS dbo.Institution_Create;
DROP PROCEDURE IF EXISTS dbo.Institution_Search;
DROP PROCEDURE IF EXISTS dbo.Institution_GetById;
DROP PROCEDURE IF EXISTS dbo.ProfileHonor_Create;
DROP PROCEDURE IF EXISTS dbo.ProfileHonor_DeleteByProfileId;
DROP PROCEDURE IF EXISTS dbo.ProfileActivity_Create;
DROP PROCEDURE IF EXISTS dbo.ProfileActivity_DeleteByProfileId;
DROP PROCEDURE IF EXISTS dbo.Profile_Delete;
DROP PROCEDURE IF EXISTS dbo.Profile_Update;
DROP PROCEDURE IF EXISTS dbo.Profile_Create;
DROP PROCEDURE IF EXISTS dbo.Profile_GetById;

DROP TABLE IF EXISTS dbo.ProfileHonor;
DROP TABLE IF EXISTS dbo.ProfileActivity;
DROP TABLE IF EXISTS dbo.Profile;
DROP TABLE IF EXISTS dbo.Institution;

COMMIT TRANSACTION;
