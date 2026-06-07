namespace ProfileProject.DataAccess.Models;

public sealed class Institution
{
    public Guid InstitutionId { get; set; }
    public string Name { get; set; } = string.Empty;
    public string? ShortName { get; set; }
    public string Slug { get; set; } = string.Empty;
    public string? InstitutionCode { get; set; }
    public string InstitutionType { get; set; } = string.Empty;
    public string ControlType { get; set; } = string.Empty;
    public string? Accreditation { get; set; }
    public short? FoundedYear { get; set; }
    public string AddressLine1 { get; set; } = string.Empty;
    public string? AddressLine2 { get; set; }
    public string City { get; set; } = string.Empty;
    public string StateProvince { get; set; } = string.Empty;
    public string PostalCode { get; set; } = string.Empty;
    public string CountryCode { get; set; } = "US";
    public string? Region { get; set; }
    public string CampusSetting { get; set; } = string.Empty;
    public decimal? Latitude { get; set; }
    public decimal? Longitude { get; set; }
    public string? WebsiteUrl { get; set; }
    public string? AdmissionsUrl { get; set; }
    public string? FinancialAidUrl { get; set; }
    public string? ApplicationUrl { get; set; }
    public string? CatalogUrl { get; set; }
    public string? AdmissionsEmail { get; set; }
    public string? AdmissionsPhone { get; set; }
    public string? Description { get; set; }
    public string? MissionStatement { get; set; }
    public string? LogoUrl { get; set; }
    public string? HeroImageUrl { get; set; }
    public int? UndergraduateEnrollment { get; set; }
    public int? GraduateEnrollment { get; set; }
    public decimal? AcceptanceRate { get; set; }
    public decimal? GraduationRate { get; set; }
    public decimal? RetentionRate { get; set; }
    public int? SatScoreLow { get; set; }
    public int? SatScoreHigh { get; set; }
    public int? ActScoreLow { get; set; }
    public int? ActScoreHigh { get; set; }
    public decimal? InStateTuition { get; set; }
    public decimal? OutOfStateTuition { get; set; }
    public decimal? RoomAndBoardCost { get; set; }
    public decimal? AverageNetPrice { get; set; }
    public string? DegreesOffered { get; set; }
    public string? PopularMajors { get; set; }
    public bool HasOnlinePrograms { get; set; }
    public bool IsActive { get; set; } = true;
    public DateTime CreatedUtc { get; set; }
    public DateTime UpdatedUtc { get; set; }
}
