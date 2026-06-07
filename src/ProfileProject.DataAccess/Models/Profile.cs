namespace ProfileProject.DataAccess.Models;

public sealed class Profile
{
    public Guid ProfileId { get; set; }
    public string FirstName { get; set; } = string.Empty;
    public string? MiddleName { get; set; }
    public string LastName { get; set; } = string.Empty;
    public string? PreferredName { get; set; }
    public DateTime DateOfBirth { get; set; }
    public string Email { get; set; } = string.Empty;
    public string? Phone { get; set; }
    public string AddressLine1 { get; set; } = string.Empty;
    public string? AddressLine2 { get; set; }
    public string City { get; set; } = string.Empty;
    public string StateProvince { get; set; } = string.Empty;
    public string PostalCode { get; set; } = string.Empty;
    public string CountryCode { get; set; } = "US";
    public string CitizenshipStatus { get; set; } = string.Empty;
    public string? CountryOfCitizenshipCode { get; set; }
    public string? ResidencyState { get; set; }
    public bool? IsFirstGenerationStudent { get; set; }
    public bool? IsVeteran { get; set; }
    public string? GenderIdentity { get; set; }
    public string? Pronouns { get; set; }
    public string HighSchoolName { get; set; } = string.Empty;
    public string? HighSchoolCode { get; set; }
    public string HighSchoolCity { get; set; } = string.Empty;
    public string HighSchoolStateProvince { get; set; } = string.Empty;
    public string HighSchoolCountryCode { get; set; } = "US";
    public DateTime ExpectedGraduationDate { get; set; }
    public decimal? GradePointAverage { get; set; }
    public decimal? GradePointAverageScale { get; set; }
    public int? ClassRank { get; set; }
    public int? ClassSize { get; set; }
    public string? CurriculumType { get; set; }
    public bool IsTestOptional { get; set; }
    public int? SatTotalScore { get; set; }
    public int? ActCompositeScore { get; set; }
    public string IntendedStartTerm { get; set; } = string.Empty;
    public short IntendedStartYear { get; set; }
    public string? IntendedDegreeType { get; set; }
    public string? IntendedMajor { get; set; }
    public string? PersonalStatement { get; set; }
    public string? AdditionalInformation { get; set; }
    public string ApplicationStatus { get; set; } = "Draft";
    public DateTime CreatedUtc { get; set; }
    public DateTime UpdatedUtc { get; set; }
    public List<ProfileActivity> Activities { get; set; } = [];
    public List<ProfileHonor> Honors { get; set; } = [];
}
