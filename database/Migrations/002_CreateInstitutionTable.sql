SET XACT_ABORT ON;
SET NOCOUNT ON;

BEGIN TRANSACTION;

IF OBJECT_ID(N'dbo.Institution', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Institution
    (
        InstitutionId UNIQUEIDENTIFIER NOT NULL,
        Name NVARCHAR(200) NOT NULL,
        ShortName NVARCHAR(100) NULL,
        Slug NVARCHAR(200) NOT NULL,
        InstitutionCode NVARCHAR(20) NULL,
        InstitutionType NVARCHAR(50) NOT NULL,
        ControlType NVARCHAR(50) NOT NULL,
        Accreditation NVARCHAR(500) NULL,
        FoundedYear SMALLINT NULL,
        AddressLine1 NVARCHAR(200) NOT NULL,
        AddressLine2 NVARCHAR(200) NULL,
        City NVARCHAR(100) NOT NULL,
        StateProvince NVARCHAR(100) NOT NULL,
        PostalCode NVARCHAR(20) NOT NULL,
        CountryCode CHAR(2) NOT NULL,
        Region NVARCHAR(100) NULL,
        CampusSetting NVARCHAR(50) NOT NULL,
        Latitude DECIMAL(9, 6) NULL,
        Longitude DECIMAL(9, 6) NULL,
        WebsiteUrl NVARCHAR(2048) NULL,
        AdmissionsUrl NVARCHAR(2048) NULL,
        FinancialAidUrl NVARCHAR(2048) NULL,
        ApplicationUrl NVARCHAR(2048) NULL,
        CatalogUrl NVARCHAR(2048) NULL,
        AdmissionsEmail NVARCHAR(320) NULL,
        AdmissionsPhone NVARCHAR(30) NULL,
        Description NVARCHAR(MAX) NULL,
        MissionStatement NVARCHAR(MAX) NULL,
        LogoUrl NVARCHAR(2048) NULL,
        HeroImageUrl NVARCHAR(2048) NULL,
        UndergraduateEnrollment INT NULL,
        GraduateEnrollment INT NULL,
        AcceptanceRate DECIMAL(6, 5) NULL,
        GraduationRate DECIMAL(6, 5) NULL,
        RetentionRate DECIMAL(6, 5) NULL,
        SatScoreLow SMALLINT NULL,
        SatScoreHigh SMALLINT NULL,
        ActScoreLow TINYINT NULL,
        ActScoreHigh TINYINT NULL,
        InStateTuition DECIMAL(12, 2) NULL,
        OutOfStateTuition DECIMAL(12, 2) NULL,
        RoomAndBoardCost DECIMAL(12, 2) NULL,
        AverageNetPrice DECIMAL(12, 2) NULL,
        DegreesOffered NVARCHAR(1000) NULL,
        PopularMajors NVARCHAR(2000) NULL,
        HasOnlinePrograms BIT NOT NULL
            CONSTRAINT DF_Institution_HasOnlinePrograms DEFAULT (0),
        IsActive BIT NOT NULL CONSTRAINT DF_Institution_IsActive DEFAULT (1),
        CreatedUtc DATETIME2(3) NOT NULL
            CONSTRAINT DF_Institution_CreatedUtc DEFAULT (SYSUTCDATETIME()),
        UpdatedUtc DATETIME2(3) NOT NULL
            CONSTRAINT DF_Institution_UpdatedUtc DEFAULT (SYSUTCDATETIME()),
        CONSTRAINT PK_Institution PRIMARY KEY CLUSTERED (InstitutionId),
        CONSTRAINT CK_Institution_CountryCode CHECK (LEN(CountryCode) = 2),
        CONSTRAINT CK_Institution_FoundedYear CHECK
            (FoundedYear IS NULL OR FoundedYear BETWEEN 1000 AND 2200),
        CONSTRAINT CK_Institution_Latitude CHECK
            (Latitude IS NULL OR Latitude BETWEEN -90 AND 90),
        CONSTRAINT CK_Institution_Longitude CHECK
            (Longitude IS NULL OR Longitude BETWEEN -180 AND 180),
        CONSTRAINT CK_Institution_Enrollment CHECK
            ((UndergraduateEnrollment IS NULL OR UndergraduateEnrollment >= 0) AND
             (GraduateEnrollment IS NULL OR GraduateEnrollment >= 0)),
        CONSTRAINT CK_Institution_Rates CHECK
            ((AcceptanceRate IS NULL OR AcceptanceRate BETWEEN 0 AND 1) AND
             (GraduationRate IS NULL OR GraduationRate BETWEEN 0 AND 1) AND
             (RetentionRate IS NULL OR RetentionRate BETWEEN 0 AND 1)),
        CONSTRAINT CK_Institution_SatRange CHECK
            ((SatScoreLow IS NULL AND SatScoreHigh IS NULL) OR
             (SatScoreLow BETWEEN 400 AND 1600 AND
              SatScoreHigh BETWEEN SatScoreLow AND 1600)),
        CONSTRAINT CK_Institution_ActRange CHECK
            ((ActScoreLow IS NULL AND ActScoreHigh IS NULL) OR
             (ActScoreLow BETWEEN 1 AND 36 AND ActScoreHigh BETWEEN ActScoreLow AND 36)),
        CONSTRAINT CK_Institution_Costs CHECK
            ((InStateTuition IS NULL OR InStateTuition >= 0) AND
             (OutOfStateTuition IS NULL OR OutOfStateTuition >= 0) AND
             (RoomAndBoardCost IS NULL OR RoomAndBoardCost >= 0) AND
             (AverageNetPrice IS NULL OR AverageNetPrice >= 0))
    );

    CREATE UNIQUE INDEX UX_Institution_Slug ON dbo.Institution (Slug);
    CREATE UNIQUE INDEX UX_Institution_Code ON dbo.Institution (InstitutionCode)
        WHERE InstitutionCode IS NOT NULL;
    CREATE INDEX IX_Institution_Catalog
        ON dbo.Institution (IsActive, StateProvince, InstitutionType, ControlType)
        INCLUDE (Name, City, UndergraduateEnrollment, AcceptanceRate, AverageNetPrice);
END;

COMMIT TRANSACTION;
