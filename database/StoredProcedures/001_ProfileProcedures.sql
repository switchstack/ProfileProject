SET NOCOUNT ON;
GO

CREATE OR ALTER PROCEDURE dbo.Profile_GetById
    @ProfileId UNIQUEIDENTIFIER
AS
BEGIN
    SET NOCOUNT ON;

    SELECT *
    FROM dbo.Profile
    WHERE ProfileId = @ProfileId;

    SELECT *
    FROM dbo.ProfileActivity
    WHERE ProfileId = @ProfileId
    ORDER BY DisplayOrder, ProfileActivityId;

    SELECT *
    FROM dbo.ProfileHonor
    WHERE ProfileId = @ProfileId
    ORDER BY DisplayOrder, ProfileHonorId;
END;
GO

CREATE OR ALTER PROCEDURE dbo.Profile_Create
    @ProfileId UNIQUEIDENTIFIER,
    @FirstName NVARCHAR(100),
    @MiddleName NVARCHAR(100) = NULL,
    @LastName NVARCHAR(100),
    @PreferredName NVARCHAR(100) = NULL,
    @DateOfBirth DATE,
    @Email NVARCHAR(320),
    @Phone NVARCHAR(30) = NULL,
    @AddressLine1 NVARCHAR(200),
    @AddressLine2 NVARCHAR(200) = NULL,
    @City NVARCHAR(100),
    @StateProvince NVARCHAR(100),
    @PostalCode NVARCHAR(20),
    @CountryCode CHAR(2),
    @CitizenshipStatus NVARCHAR(50),
    @CountryOfCitizenshipCode CHAR(2) = NULL,
    @ResidencyState NVARCHAR(100) = NULL,
    @IsFirstGenerationStudent BIT = NULL,
    @IsVeteran BIT = NULL,
    @GenderIdentity NVARCHAR(100) = NULL,
    @Pronouns NVARCHAR(50) = NULL,
    @HighSchoolName NVARCHAR(200),
    @HighSchoolCode NVARCHAR(20) = NULL,
    @HighSchoolCity NVARCHAR(100),
    @HighSchoolStateProvince NVARCHAR(100),
    @HighSchoolCountryCode CHAR(2),
    @ExpectedGraduationDate DATE,
    @GradePointAverage DECIMAL(5, 3) = NULL,
    @GradePointAverageScale DECIMAL(5, 3) = NULL,
    @ClassRank INT = NULL,
    @ClassSize INT = NULL,
    @CurriculumType NVARCHAR(100) = NULL,
    @IsTestOptional BIT,
    @SatTotalScore SMALLINT = NULL,
    @ActCompositeScore TINYINT = NULL,
    @IntendedStartTerm NVARCHAR(20),
    @IntendedStartYear SMALLINT,
    @IntendedDegreeType NVARCHAR(100) = NULL,
    @IntendedMajor NVARCHAR(200) = NULL,
    @PersonalStatement NVARCHAR(MAX) = NULL,
    @AdditionalInformation NVARCHAR(MAX) = NULL,
    @ApplicationStatus NVARCHAR(30)
AS
BEGIN
    SET NOCOUNT ON;

    INSERT dbo.Profile
    (
        ProfileId, FirstName, MiddleName, LastName, PreferredName, DateOfBirth,
        Email, Phone, AddressLine1, AddressLine2, City, StateProvince, PostalCode,
        CountryCode, CitizenshipStatus, CountryOfCitizenshipCode, ResidencyState,
        IsFirstGenerationStudent, IsVeteran, GenderIdentity, Pronouns,
        HighSchoolName, HighSchoolCode, HighSchoolCity, HighSchoolStateProvince,
        HighSchoolCountryCode, ExpectedGraduationDate, GradePointAverage,
        GradePointAverageScale, ClassRank, ClassSize, CurriculumType, IsTestOptional,
        SatTotalScore, ActCompositeScore, IntendedStartTerm, IntendedStartYear,
        IntendedDegreeType, IntendedMajor, PersonalStatement, AdditionalInformation,
        ApplicationStatus
    )
    VALUES
    (
        @ProfileId, @FirstName, @MiddleName, @LastName, @PreferredName, @DateOfBirth,
        @Email, @Phone, @AddressLine1, @AddressLine2, @City, @StateProvince, @PostalCode,
        @CountryCode, @CitizenshipStatus, @CountryOfCitizenshipCode, @ResidencyState,
        @IsFirstGenerationStudent, @IsVeteran, @GenderIdentity, @Pronouns,
        @HighSchoolName, @HighSchoolCode, @HighSchoolCity, @HighSchoolStateProvince,
        @HighSchoolCountryCode, @ExpectedGraduationDate, @GradePointAverage,
        @GradePointAverageScale, @ClassRank, @ClassSize, @CurriculumType, @IsTestOptional,
        @SatTotalScore, @ActCompositeScore, @IntendedStartTerm, @IntendedStartYear,
        @IntendedDegreeType, @IntendedMajor, @PersonalStatement, @AdditionalInformation,
        @ApplicationStatus
    );
END;
GO

CREATE OR ALTER PROCEDURE dbo.Profile_Update
    @ProfileId UNIQUEIDENTIFIER,
    @FirstName NVARCHAR(100),
    @MiddleName NVARCHAR(100) = NULL,
    @LastName NVARCHAR(100),
    @PreferredName NVARCHAR(100) = NULL,
    @DateOfBirth DATE,
    @Email NVARCHAR(320),
    @Phone NVARCHAR(30) = NULL,
    @AddressLine1 NVARCHAR(200),
    @AddressLine2 NVARCHAR(200) = NULL,
    @City NVARCHAR(100),
    @StateProvince NVARCHAR(100),
    @PostalCode NVARCHAR(20),
    @CountryCode CHAR(2),
    @CitizenshipStatus NVARCHAR(50),
    @CountryOfCitizenshipCode CHAR(2) = NULL,
    @ResidencyState NVARCHAR(100) = NULL,
    @IsFirstGenerationStudent BIT = NULL,
    @IsVeteran BIT = NULL,
    @GenderIdentity NVARCHAR(100) = NULL,
    @Pronouns NVARCHAR(50) = NULL,
    @HighSchoolName NVARCHAR(200),
    @HighSchoolCode NVARCHAR(20) = NULL,
    @HighSchoolCity NVARCHAR(100),
    @HighSchoolStateProvince NVARCHAR(100),
    @HighSchoolCountryCode CHAR(2),
    @ExpectedGraduationDate DATE,
    @GradePointAverage DECIMAL(5, 3) = NULL,
    @GradePointAverageScale DECIMAL(5, 3) = NULL,
    @ClassRank INT = NULL,
    @ClassSize INT = NULL,
    @CurriculumType NVARCHAR(100) = NULL,
    @IsTestOptional BIT,
    @SatTotalScore SMALLINT = NULL,
    @ActCompositeScore TINYINT = NULL,
    @IntendedStartTerm NVARCHAR(20),
    @IntendedStartYear SMALLINT,
    @IntendedDegreeType NVARCHAR(100) = NULL,
    @IntendedMajor NVARCHAR(200) = NULL,
    @PersonalStatement NVARCHAR(MAX) = NULL,
    @AdditionalInformation NVARCHAR(MAX) = NULL,
    @ApplicationStatus NVARCHAR(30)
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE dbo.Profile
    SET FirstName = @FirstName,
        MiddleName = @MiddleName,
        LastName = @LastName,
        PreferredName = @PreferredName,
        DateOfBirth = @DateOfBirth,
        Email = @Email,
        Phone = @Phone,
        AddressLine1 = @AddressLine1,
        AddressLine2 = @AddressLine2,
        City = @City,
        StateProvince = @StateProvince,
        PostalCode = @PostalCode,
        CountryCode = @CountryCode,
        CitizenshipStatus = @CitizenshipStatus,
        CountryOfCitizenshipCode = @CountryOfCitizenshipCode,
        ResidencyState = @ResidencyState,
        IsFirstGenerationStudent = @IsFirstGenerationStudent,
        IsVeteran = @IsVeteran,
        GenderIdentity = @GenderIdentity,
        Pronouns = @Pronouns,
        HighSchoolName = @HighSchoolName,
        HighSchoolCode = @HighSchoolCode,
        HighSchoolCity = @HighSchoolCity,
        HighSchoolStateProvince = @HighSchoolStateProvince,
        HighSchoolCountryCode = @HighSchoolCountryCode,
        ExpectedGraduationDate = @ExpectedGraduationDate,
        GradePointAverage = @GradePointAverage,
        GradePointAverageScale = @GradePointAverageScale,
        ClassRank = @ClassRank,
        ClassSize = @ClassSize,
        CurriculumType = @CurriculumType,
        IsTestOptional = @IsTestOptional,
        SatTotalScore = @SatTotalScore,
        ActCompositeScore = @ActCompositeScore,
        IntendedStartTerm = @IntendedStartTerm,
        IntendedStartYear = @IntendedStartYear,
        IntendedDegreeType = @IntendedDegreeType,
        IntendedMajor = @IntendedMajor,
        PersonalStatement = @PersonalStatement,
        AdditionalInformation = @AdditionalInformation,
        ApplicationStatus = @ApplicationStatus,
        UpdatedUtc = SYSUTCDATETIME()
    WHERE ProfileId = @ProfileId;

    SELECT @@ROWCOUNT;
END;
GO

CREATE OR ALTER PROCEDURE dbo.Profile_Delete
    @ProfileId UNIQUEIDENTIFIER
AS
BEGIN
    SET NOCOUNT ON;
    DELETE dbo.Profile WHERE ProfileId = @ProfileId;
    SELECT @@ROWCOUNT;
END;
GO

CREATE OR ALTER PROCEDURE dbo.ProfileActivity_DeleteByProfileId
    @ProfileId UNIQUEIDENTIFIER
AS
BEGIN
    SET NOCOUNT ON;
    DELETE dbo.ProfileActivity WHERE ProfileId = @ProfileId;
END;
GO

CREATE OR ALTER PROCEDURE dbo.ProfileActivity_Create
    @ProfileActivityId UNIQUEIDENTIFIER,
    @ProfileId UNIQUEIDENTIFIER,
    @ActivityName NVARCHAR(200),
    @OrganizationName NVARCHAR(200) = NULL,
    @PositionTitle NVARCHAR(150) = NULL,
    @Description NVARCHAR(1000) = NULL,
    @GradeLevels NVARCHAR(50),
    @HoursPerWeek DECIMAL(5, 2) = NULL,
    @WeeksPerYear SMALLINT = NULL,
    @IntendsToContinue BIT,
    @DisplayOrder INT
AS
BEGIN
    SET NOCOUNT ON;
    INSERT dbo.ProfileActivity
    (
        ProfileActivityId, ProfileId, ActivityName, OrganizationName, PositionTitle,
        Description, GradeLevels, HoursPerWeek, WeeksPerYear, IntendsToContinue,
        DisplayOrder
    )
    VALUES
    (
        @ProfileActivityId, @ProfileId, @ActivityName, @OrganizationName, @PositionTitle,
        @Description, @GradeLevels, @HoursPerWeek, @WeeksPerYear, @IntendsToContinue,
        @DisplayOrder
    );
END;
GO

CREATE OR ALTER PROCEDURE dbo.ProfileHonor_DeleteByProfileId
    @ProfileId UNIQUEIDENTIFIER
AS
BEGIN
    SET NOCOUNT ON;
    DELETE dbo.ProfileHonor WHERE ProfileId = @ProfileId;
END;
GO

CREATE OR ALTER PROCEDURE dbo.ProfileHonor_Create
    @ProfileHonorId UNIQUEIDENTIFIER,
    @ProfileId UNIQUEIDENTIFIER,
    @HonorName NVARCHAR(200),
    @RecognitionLevel NVARCHAR(50),
    @GradeLevels NVARCHAR(50),
    @Description NVARCHAR(1000) = NULL,
    @DisplayOrder INT
AS
BEGIN
    SET NOCOUNT ON;
    INSERT dbo.ProfileHonor
    (
        ProfileHonorId, ProfileId, HonorName, RecognitionLevel, GradeLevels,
        Description, DisplayOrder
    )
    VALUES
    (
        @ProfileHonorId, @ProfileId, @HonorName, @RecognitionLevel, @GradeLevels,
        @Description, @DisplayOrder
    );
END;
GO
