using ProfileProject.DataAccess.Models;

namespace ProfileProject.DataAccess.Validation;

internal static class DataModelValidator
{
    public static void Validate(Profile profile)
    {
        ArgumentNullException.ThrowIfNull(profile);
        Required(profile.FirstName, nameof(profile.FirstName), 100);
        Required(profile.LastName, nameof(profile.LastName), 100);
        Required(profile.Email, nameof(profile.Email), 320);
        Required(profile.AddressLine1, nameof(profile.AddressLine1), 200);
        Required(profile.City, nameof(profile.City), 100);
        Required(profile.StateProvince, nameof(profile.StateProvince), 100);
        Required(profile.PostalCode, nameof(profile.PostalCode), 20);
        Required(profile.CountryCode, nameof(profile.CountryCode), 2);
        Required(profile.CitizenshipStatus, nameof(profile.CitizenshipStatus), 50);
        Required(profile.HighSchoolName, nameof(profile.HighSchoolName), 200);
        Required(profile.HighSchoolCity, nameof(profile.HighSchoolCity), 100);
        Required(profile.HighSchoolStateProvince, nameof(profile.HighSchoolStateProvince), 100);
        Required(profile.HighSchoolCountryCode, nameof(profile.HighSchoolCountryCode), 2);
        Required(profile.IntendedStartTerm, nameof(profile.IntendedStartTerm), 20);
        Required(profile.ApplicationStatus, nameof(profile.ApplicationStatus), 30);

        if (profile.DateOfBirth == default || profile.ExpectedGraduationDate == default)
        {
            throw new ArgumentException("Date of birth and expected graduation date are required.");
        }

        if (profile.IntendedStartYear is < 2000 or > 2200)
        {
            throw new ArgumentOutOfRangeException(
                nameof(profile.IntendedStartYear),
                "Intended start year must be between 2000 and 2200.");
        }

        if (profile.ClassRank.HasValue && profile.ClassSize.HasValue &&
            profile.ClassRank > profile.ClassSize)
        {
            throw new ArgumentException("Class rank cannot be greater than class size.");
        }
    }

    public static void Validate(Institution institution)
    {
        ArgumentNullException.ThrowIfNull(institution);
        Required(institution.Name, nameof(institution.Name), 200);
        Required(institution.Slug, nameof(institution.Slug), 200);
        Required(institution.InstitutionType, nameof(institution.InstitutionType), 50);
        Required(institution.ControlType, nameof(institution.ControlType), 50);
        Required(institution.AddressLine1, nameof(institution.AddressLine1), 200);
        Required(institution.City, nameof(institution.City), 100);
        Required(institution.StateProvince, nameof(institution.StateProvince), 100);
        Required(institution.PostalCode, nameof(institution.PostalCode), 20);
        Required(institution.CountryCode, nameof(institution.CountryCode), 2);
        Required(institution.CampusSetting, nameof(institution.CampusSetting), 50);
    }

    public static void Validate(InstitutionSearch search)
    {
        ArgumentNullException.ThrowIfNull(search);
        if (search.Offset < 0)
        {
            throw new ArgumentOutOfRangeException(nameof(search.Offset));
        }

        if (search.PageSize is < 1 or > 100)
        {
            throw new ArgumentOutOfRangeException(
                nameof(search.PageSize),
                "Page size must be between 1 and 100.");
        }
    }

    private static void Required(string value, string parameterName, int maximumLength)
    {
        if (string.IsNullOrWhiteSpace(value))
        {
            throw new ArgumentException("A value is required.", parameterName);
        }

        if (value.Length > maximumLength)
        {
            throw new ArgumentException(
                $"The value cannot exceed {maximumLength} characters.",
                parameterName);
        }
    }
}
