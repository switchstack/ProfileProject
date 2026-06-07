SET NOCOUNT ON;
GO

CREATE OR ALTER PROCEDURE dbo.Institution_GetById
    @InstitutionId UNIQUEIDENTIFIER
AS
BEGIN
    SET NOCOUNT ON;
    SELECT * FROM dbo.Institution WHERE InstitutionId = @InstitutionId;
END;
GO

CREATE OR ALTER PROCEDURE dbo.Institution_Search
    @SearchText NVARCHAR(200) = NULL,
    @StateProvince NVARCHAR(100) = NULL,
    @InstitutionType NVARCHAR(50) = NULL,
    @ControlType NVARCHAR(50) = NULL,
    @Offset INT = 0,
    @PageSize INT = 25
AS
BEGIN
    SET NOCOUNT ON;

    IF @Offset < 0 OR @PageSize NOT BETWEEN 1 AND 100
        THROW 50001, 'Invalid institution search paging values.', 1;

    SELECT *
    FROM dbo.Institution
    WHERE IsActive = 1
      AND (@SearchText IS NULL OR Name LIKE N'%' + @SearchText + N'%'
           OR City LIKE N'%' + @SearchText + N'%')
      AND (@StateProvince IS NULL OR StateProvince = @StateProvince)
      AND (@InstitutionType IS NULL OR InstitutionType = @InstitutionType)
      AND (@ControlType IS NULL OR ControlType = @ControlType)
    ORDER BY Name, InstitutionId
    OFFSET @Offset ROWS FETCH NEXT @PageSize ROWS ONLY;
END;
GO

CREATE OR ALTER PROCEDURE dbo.Institution_Create
    @InstitutionId UNIQUEIDENTIFIER,
    @Name NVARCHAR(200),
    @ShortName NVARCHAR(100) = NULL,
    @Slug NVARCHAR(200),
    @InstitutionCode NVARCHAR(20) = NULL,
    @InstitutionType NVARCHAR(50),
    @ControlType NVARCHAR(50),
    @Accreditation NVARCHAR(500) = NULL,
    @FoundedYear SMALLINT = NULL,
    @AddressLine1 NVARCHAR(200),
    @AddressLine2 NVARCHAR(200) = NULL,
    @City NVARCHAR(100),
    @StateProvince NVARCHAR(100),
    @PostalCode NVARCHAR(20),
    @CountryCode CHAR(2),
    @Region NVARCHAR(100) = NULL,
    @CampusSetting NVARCHAR(50),
    @Latitude DECIMAL(9, 6) = NULL,
    @Longitude DECIMAL(9, 6) = NULL,
    @WebsiteUrl NVARCHAR(2048) = NULL,
    @AdmissionsUrl NVARCHAR(2048) = NULL,
    @FinancialAidUrl NVARCHAR(2048) = NULL,
    @ApplicationUrl NVARCHAR(2048) = NULL,
    @CatalogUrl NVARCHAR(2048) = NULL,
    @AdmissionsEmail NVARCHAR(320) = NULL,
    @AdmissionsPhone NVARCHAR(30) = NULL,
    @Description NVARCHAR(MAX) = NULL,
    @MissionStatement NVARCHAR(MAX) = NULL,
    @LogoUrl NVARCHAR(2048) = NULL,
    @HeroImageUrl NVARCHAR(2048) = NULL,
    @UndergraduateEnrollment INT = NULL,
    @GraduateEnrollment INT = NULL,
    @AcceptanceRate DECIMAL(6, 5) = NULL,
    @GraduationRate DECIMAL(6, 5) = NULL,
    @RetentionRate DECIMAL(6, 5) = NULL,
    @SatScoreLow SMALLINT = NULL,
    @SatScoreHigh SMALLINT = NULL,
    @ActScoreLow TINYINT = NULL,
    @ActScoreHigh TINYINT = NULL,
    @InStateTuition DECIMAL(12, 2) = NULL,
    @OutOfStateTuition DECIMAL(12, 2) = NULL,
    @RoomAndBoardCost DECIMAL(12, 2) = NULL,
    @AverageNetPrice DECIMAL(12, 2) = NULL,
    @DegreesOffered NVARCHAR(1000) = NULL,
    @PopularMajors NVARCHAR(2000) = NULL,
    @HasOnlinePrograms BIT,
    @IsActive BIT
AS
BEGIN
    SET NOCOUNT ON;

    INSERT dbo.Institution
    (
        InstitutionId, Name, ShortName, Slug, InstitutionCode, InstitutionType,
        ControlType, Accreditation, FoundedYear, AddressLine1, AddressLine2, City,
        StateProvince, PostalCode, CountryCode, Region, CampusSetting, Latitude,
        Longitude, WebsiteUrl, AdmissionsUrl, FinancialAidUrl, ApplicationUrl,
        CatalogUrl, AdmissionsEmail, AdmissionsPhone, Description, MissionStatement,
        LogoUrl, HeroImageUrl, UndergraduateEnrollment, GraduateEnrollment,
        AcceptanceRate, GraduationRate, RetentionRate, SatScoreLow, SatScoreHigh,
        ActScoreLow, ActScoreHigh, InStateTuition, OutOfStateTuition, RoomAndBoardCost,
        AverageNetPrice, DegreesOffered, PopularMajors, HasOnlinePrograms, IsActive
    )
    VALUES
    (
        @InstitutionId, @Name, @ShortName, @Slug, @InstitutionCode, @InstitutionType,
        @ControlType, @Accreditation, @FoundedYear, @AddressLine1, @AddressLine2, @City,
        @StateProvince, @PostalCode, @CountryCode, @Region, @CampusSetting, @Latitude,
        @Longitude, @WebsiteUrl, @AdmissionsUrl, @FinancialAidUrl, @ApplicationUrl,
        @CatalogUrl, @AdmissionsEmail, @AdmissionsPhone, @Description, @MissionStatement,
        @LogoUrl, @HeroImageUrl, @UndergraduateEnrollment, @GraduateEnrollment,
        @AcceptanceRate, @GraduationRate, @RetentionRate, @SatScoreLow, @SatScoreHigh,
        @ActScoreLow, @ActScoreHigh, @InStateTuition, @OutOfStateTuition, @RoomAndBoardCost,
        @AverageNetPrice, @DegreesOffered, @PopularMajors, @HasOnlinePrograms, @IsActive
    );
END;
GO

CREATE OR ALTER PROCEDURE dbo.Institution_Update
    @InstitutionId UNIQUEIDENTIFIER,
    @Name NVARCHAR(200),
    @ShortName NVARCHAR(100) = NULL,
    @Slug NVARCHAR(200),
    @InstitutionCode NVARCHAR(20) = NULL,
    @InstitutionType NVARCHAR(50),
    @ControlType NVARCHAR(50),
    @Accreditation NVARCHAR(500) = NULL,
    @FoundedYear SMALLINT = NULL,
    @AddressLine1 NVARCHAR(200),
    @AddressLine2 NVARCHAR(200) = NULL,
    @City NVARCHAR(100),
    @StateProvince NVARCHAR(100),
    @PostalCode NVARCHAR(20),
    @CountryCode CHAR(2),
    @Region NVARCHAR(100) = NULL,
    @CampusSetting NVARCHAR(50),
    @Latitude DECIMAL(9, 6) = NULL,
    @Longitude DECIMAL(9, 6) = NULL,
    @WebsiteUrl NVARCHAR(2048) = NULL,
    @AdmissionsUrl NVARCHAR(2048) = NULL,
    @FinancialAidUrl NVARCHAR(2048) = NULL,
    @ApplicationUrl NVARCHAR(2048) = NULL,
    @CatalogUrl NVARCHAR(2048) = NULL,
    @AdmissionsEmail NVARCHAR(320) = NULL,
    @AdmissionsPhone NVARCHAR(30) = NULL,
    @Description NVARCHAR(MAX) = NULL,
    @MissionStatement NVARCHAR(MAX) = NULL,
    @LogoUrl NVARCHAR(2048) = NULL,
    @HeroImageUrl NVARCHAR(2048) = NULL,
    @UndergraduateEnrollment INT = NULL,
    @GraduateEnrollment INT = NULL,
    @AcceptanceRate DECIMAL(6, 5) = NULL,
    @GraduationRate DECIMAL(6, 5) = NULL,
    @RetentionRate DECIMAL(6, 5) = NULL,
    @SatScoreLow SMALLINT = NULL,
    @SatScoreHigh SMALLINT = NULL,
    @ActScoreLow TINYINT = NULL,
    @ActScoreHigh TINYINT = NULL,
    @InStateTuition DECIMAL(12, 2) = NULL,
    @OutOfStateTuition DECIMAL(12, 2) = NULL,
    @RoomAndBoardCost DECIMAL(12, 2) = NULL,
    @AverageNetPrice DECIMAL(12, 2) = NULL,
    @DegreesOffered NVARCHAR(1000) = NULL,
    @PopularMajors NVARCHAR(2000) = NULL,
    @HasOnlinePrograms BIT,
    @IsActive BIT
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE dbo.Institution
    SET Name = @Name,
        ShortName = @ShortName,
        Slug = @Slug,
        InstitutionCode = @InstitutionCode,
        InstitutionType = @InstitutionType,
        ControlType = @ControlType,
        Accreditation = @Accreditation,
        FoundedYear = @FoundedYear,
        AddressLine1 = @AddressLine1,
        AddressLine2 = @AddressLine2,
        City = @City,
        StateProvince = @StateProvince,
        PostalCode = @PostalCode,
        CountryCode = @CountryCode,
        Region = @Region,
        CampusSetting = @CampusSetting,
        Latitude = @Latitude,
        Longitude = @Longitude,
        WebsiteUrl = @WebsiteUrl,
        AdmissionsUrl = @AdmissionsUrl,
        FinancialAidUrl = @FinancialAidUrl,
        ApplicationUrl = @ApplicationUrl,
        CatalogUrl = @CatalogUrl,
        AdmissionsEmail = @AdmissionsEmail,
        AdmissionsPhone = @AdmissionsPhone,
        Description = @Description,
        MissionStatement = @MissionStatement,
        LogoUrl = @LogoUrl,
        HeroImageUrl = @HeroImageUrl,
        UndergraduateEnrollment = @UndergraduateEnrollment,
        GraduateEnrollment = @GraduateEnrollment,
        AcceptanceRate = @AcceptanceRate,
        GraduationRate = @GraduationRate,
        RetentionRate = @RetentionRate,
        SatScoreLow = @SatScoreLow,
        SatScoreHigh = @SatScoreHigh,
        ActScoreLow = @ActScoreLow,
        ActScoreHigh = @ActScoreHigh,
        InStateTuition = @InStateTuition,
        OutOfStateTuition = @OutOfStateTuition,
        RoomAndBoardCost = @RoomAndBoardCost,
        AverageNetPrice = @AverageNetPrice,
        DegreesOffered = @DegreesOffered,
        PopularMajors = @PopularMajors,
        HasOnlinePrograms = @HasOnlinePrograms,
        IsActive = @IsActive,
        UpdatedUtc = SYSUTCDATETIME()
    WHERE InstitutionId = @InstitutionId;

    SELECT @@ROWCOUNT;
END;
GO

CREATE OR ALTER PROCEDURE dbo.Institution_Delete
    @InstitutionId UNIQUEIDENTIFIER
AS
BEGIN
    SET NOCOUNT ON;
    DELETE dbo.Institution WHERE InstitutionId = @InstitutionId;
    SELECT @@ROWCOUNT;
END;
GO
