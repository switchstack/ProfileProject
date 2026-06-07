using ProfileProject.DataAccess.Models;
using ProfileProject.DataAccess.Validation;
using Xunit;

namespace ProfileProject.DataAccess.Tests;

public sealed class DataModelValidatorTests
{
    [Fact]
    public void Profile_WithRequiredApplicationFields_IsValid()
    {
        var profile = ValidProfile();

        DataModelValidator.Validate(profile);
    }

    [Fact]
    public void Profile_WithRankGreaterThanClassSize_IsRejected()
    {
        var profile = ValidProfile();
        profile.ClassRank = 51;
        profile.ClassSize = 50;

        Assert.Throws<ArgumentException>(() => DataModelValidator.Validate(profile));
    }

    [Fact]
    public void Institution_WithCatalogFields_IsValid()
    {
        var institution = new Institution
        {
            Name = "Example University",
            Slug = "example-university",
            InstitutionType = "University",
            ControlType = "Private nonprofit",
            AddressLine1 = "1 College Way",
            City = "Example",
            StateProvince = "NY",
            PostalCode = "10001",
            CountryCode = "US",
            CampusSetting = "Urban"
        };

        DataModelValidator.Validate(institution);
    }

    [Theory]
    [InlineData(-1, 25)]
    [InlineData(0, 0)]
    [InlineData(0, 101)]
    public void InstitutionSearch_WithInvalidPaging_IsRejected(int offset, int pageSize)
    {
        var search = new InstitutionSearch(Offset: offset, PageSize: pageSize);

        Assert.Throws<ArgumentOutOfRangeException>(() => DataModelValidator.Validate(search));
    }

    private static Profile ValidProfile() =>
        new()
        {
            FirstName = "Alex",
            LastName = "Student",
            DateOfBirth = new DateTime(2008, 5, 1),
            Email = "alex@example.com",
            AddressLine1 = "1 Main Street",
            City = "Example",
            StateProvince = "NY",
            PostalCode = "10001",
            CountryCode = "US",
            CitizenshipStatus = "US Citizen",
            HighSchoolName = "Example High School",
            HighSchoolCity = "Example",
            HighSchoolStateProvince = "NY",
            HighSchoolCountryCode = "US",
            ExpectedGraduationDate = new DateTime(2027, 6, 1),
            IntendedStartTerm = "Fall",
            IntendedStartYear = 2027,
            ApplicationStatus = "Draft"
        };
}
