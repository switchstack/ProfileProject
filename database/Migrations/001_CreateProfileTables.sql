SET XACT_ABORT ON;
SET NOCOUNT ON;

BEGIN TRANSACTION;

IF OBJECT_ID(N'dbo.Profile', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Profile
    (
        ProfileId UNIQUEIDENTIFIER NOT NULL,
        FirstName NVARCHAR(100) NOT NULL,
        MiddleName NVARCHAR(100) NULL,
        LastName NVARCHAR(100) NOT NULL,
        PreferredName NVARCHAR(100) NULL,
        DateOfBirth DATE NOT NULL,
        Email NVARCHAR(320) NOT NULL,
        Phone NVARCHAR(30) NULL,
        AddressLine1 NVARCHAR(200) NOT NULL,
        AddressLine2 NVARCHAR(200) NULL,
        City NVARCHAR(100) NOT NULL,
        StateProvince NVARCHAR(100) NOT NULL,
        PostalCode NVARCHAR(20) NOT NULL,
        CountryCode CHAR(2) NOT NULL,
        CitizenshipStatus NVARCHAR(50) NOT NULL,
        CountryOfCitizenshipCode CHAR(2) NULL,
        ResidencyState NVARCHAR(100) NULL,
        IsFirstGenerationStudent BIT NULL,
        IsVeteran BIT NULL,
        GenderIdentity NVARCHAR(100) NULL,
        Pronouns NVARCHAR(50) NULL,
        HighSchoolName NVARCHAR(200) NOT NULL,
        HighSchoolCode NVARCHAR(20) NULL,
        HighSchoolCity NVARCHAR(100) NOT NULL,
        HighSchoolStateProvince NVARCHAR(100) NOT NULL,
        HighSchoolCountryCode CHAR(2) NOT NULL,
        ExpectedGraduationDate DATE NOT NULL,
        GradePointAverage DECIMAL(5, 3) NULL,
        GradePointAverageScale DECIMAL(5, 3) NULL,
        ClassRank INT NULL,
        ClassSize INT NULL,
        CurriculumType NVARCHAR(100) NULL,
        IsTestOptional BIT NOT NULL CONSTRAINT DF_Profile_IsTestOptional DEFAULT (0),
        SatTotalScore SMALLINT NULL,
        ActCompositeScore TINYINT NULL,
        IntendedStartTerm NVARCHAR(20) NOT NULL,
        IntendedStartYear SMALLINT NOT NULL,
        IntendedDegreeType NVARCHAR(100) NULL,
        IntendedMajor NVARCHAR(200) NULL,
        PersonalStatement NVARCHAR(MAX) NULL,
        AdditionalInformation NVARCHAR(MAX) NULL,
        ApplicationStatus NVARCHAR(30) NOT NULL
            CONSTRAINT DF_Profile_ApplicationStatus DEFAULT (N'Draft'),
        CreatedUtc DATETIME2(3) NOT NULL
            CONSTRAINT DF_Profile_CreatedUtc DEFAULT (SYSUTCDATETIME()),
        UpdatedUtc DATETIME2(3) NOT NULL
            CONSTRAINT DF_Profile_UpdatedUtc DEFAULT (SYSUTCDATETIME()),
        CONSTRAINT PK_Profile PRIMARY KEY CLUSTERED (ProfileId),
        CONSTRAINT CK_Profile_CountryCode CHECK (LEN(CountryCode) = 2),
        CONSTRAINT CK_Profile_HighSchoolCountryCode CHECK (LEN(HighSchoolCountryCode) = 2),
        CONSTRAINT CK_Profile_GraduationAfterBirth CHECK (ExpectedGraduationDate > DateOfBirth),
        CONSTRAINT CK_Profile_Gpa CHECK
            (GradePointAverage IS NULL OR
             (GradePointAverage >= 0 AND GradePointAverageScale IS NOT NULL AND
              GradePointAverageScale > 0 AND GradePointAverage <= GradePointAverageScale)),
        CONSTRAINT CK_Profile_ClassRank CHECK
            (ClassRank IS NULL OR
             (ClassRank > 0 AND ClassSize IS NOT NULL AND ClassSize > 0 AND ClassRank <= ClassSize)),
        CONSTRAINT CK_Profile_Sat CHECK (SatTotalScore IS NULL OR SatTotalScore BETWEEN 400 AND 1600),
        CONSTRAINT CK_Profile_Act CHECK (ActCompositeScore IS NULL OR ActCompositeScore BETWEEN 1 AND 36),
        CONSTRAINT CK_Profile_StartYear CHECK (IntendedStartYear BETWEEN 2000 AND 2200),
        CONSTRAINT CK_Profile_Status CHECK
            (ApplicationStatus IN (N'Draft', N'Ready', N'Submitted', N'Archived'))
    );

    CREATE UNIQUE INDEX UX_Profile_Email ON dbo.Profile (Email);
    CREATE INDEX IX_Profile_Name ON dbo.Profile (LastName, FirstName);
END;

IF OBJECT_ID(N'dbo.ProfileActivity', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.ProfileActivity
    (
        ProfileActivityId UNIQUEIDENTIFIER NOT NULL,
        ProfileId UNIQUEIDENTIFIER NOT NULL,
        ActivityName NVARCHAR(200) NOT NULL,
        OrganizationName NVARCHAR(200) NULL,
        PositionTitle NVARCHAR(150) NULL,
        Description NVARCHAR(1000) NULL,
        GradeLevels NVARCHAR(50) NOT NULL,
        HoursPerWeek DECIMAL(5, 2) NULL,
        WeeksPerYear SMALLINT NULL,
        IntendsToContinue BIT NOT NULL CONSTRAINT DF_ProfileActivity_Continue DEFAULT (0),
        DisplayOrder INT NOT NULL CONSTRAINT DF_ProfileActivity_DisplayOrder DEFAULT (0),
        CONSTRAINT PK_ProfileActivity PRIMARY KEY CLUSTERED (ProfileActivityId),
        CONSTRAINT FK_ProfileActivity_Profile FOREIGN KEY (ProfileId)
            REFERENCES dbo.Profile (ProfileId) ON DELETE CASCADE,
        CONSTRAINT CK_ProfileActivity_Hours CHECK
            (HoursPerWeek IS NULL OR HoursPerWeek BETWEEN 0 AND 168),
        CONSTRAINT CK_ProfileActivity_Weeks CHECK
            (WeeksPerYear IS NULL OR WeeksPerYear BETWEEN 0 AND 52),
        CONSTRAINT CK_ProfileActivity_DisplayOrder CHECK (DisplayOrder >= 0)
    );

    CREATE INDEX IX_ProfileActivity_ProfileId
        ON dbo.ProfileActivity (ProfileId, DisplayOrder);
END;

IF OBJECT_ID(N'dbo.ProfileHonor', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.ProfileHonor
    (
        ProfileHonorId UNIQUEIDENTIFIER NOT NULL,
        ProfileId UNIQUEIDENTIFIER NOT NULL,
        HonorName NVARCHAR(200) NOT NULL,
        RecognitionLevel NVARCHAR(50) NOT NULL,
        GradeLevels NVARCHAR(50) NOT NULL,
        Description NVARCHAR(1000) NULL,
        DisplayOrder INT NOT NULL CONSTRAINT DF_ProfileHonor_DisplayOrder DEFAULT (0),
        CONSTRAINT PK_ProfileHonor PRIMARY KEY CLUSTERED (ProfileHonorId),
        CONSTRAINT FK_ProfileHonor_Profile FOREIGN KEY (ProfileId)
            REFERENCES dbo.Profile (ProfileId) ON DELETE CASCADE,
        CONSTRAINT CK_ProfileHonor_DisplayOrder CHECK (DisplayOrder >= 0)
    );

    CREATE INDEX IX_ProfileHonor_ProfileId
        ON dbo.ProfileHonor (ProfileId, DisplayOrder);
END;

COMMIT TRANSACTION;
