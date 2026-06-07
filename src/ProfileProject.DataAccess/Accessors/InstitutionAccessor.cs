using System.Data;
using Dapper;
using ProfileProject.DataAccess.Abstractions;
using ProfileProject.DataAccess.Connections;
using ProfileProject.DataAccess.Models;
using ProfileProject.DataAccess.Validation;

namespace ProfileProject.DataAccess.Accessors;

internal sealed class InstitutionAccessor(IDbConnectionFactory connectionFactory)
    : IInstitutionAccessor
{
    public async Task<Institution?> GetByIdAsync(
        Guid institutionId,
        CancellationToken cancellationToken = default)
    {
        await using var connection = connectionFactory.CreateConnection();
        await connection.OpenAsync(cancellationToken);
        return await connection.QuerySingleOrDefaultAsync<Institution>(new CommandDefinition(
            "dbo.Institution_GetById",
            new { InstitutionId = institutionId },
            commandType: CommandType.StoredProcedure,
            cancellationToken: cancellationToken));
    }

    public async Task<IReadOnlyList<Institution>> SearchAsync(
        InstitutionSearch search,
        CancellationToken cancellationToken = default)
    {
        DataModelValidator.Validate(search);

        await using var connection = connectionFactory.CreateConnection();
        await connection.OpenAsync(cancellationToken);
        var institutions = await connection.QueryAsync<Institution>(new CommandDefinition(
            "dbo.Institution_Search",
            search,
            commandType: CommandType.StoredProcedure,
            cancellationToken: cancellationToken));
        return institutions.AsList();
    }

    public async Task<Guid> CreateAsync(
        Institution institution,
        CancellationToken cancellationToken = default)
    {
        DataModelValidator.Validate(institution);
        institution.InstitutionId = institution.InstitutionId == Guid.Empty
            ? Guid.NewGuid()
            : institution.InstitutionId;

        await using var connection = connectionFactory.CreateConnection();
        await connection.OpenAsync(cancellationToken);
        await connection.ExecuteAsync(InstitutionCommand(
            "dbo.Institution_Create",
            institution,
            cancellationToken));
        return institution.InstitutionId;
    }

    public async Task<bool> UpdateAsync(
        Institution institution,
        CancellationToken cancellationToken = default)
    {
        DataModelValidator.Validate(institution);
        if (institution.InstitutionId == Guid.Empty)
        {
            throw new ArgumentException("InstitutionId is required.", nameof(institution));
        }

        await using var connection = connectionFactory.CreateConnection();
        await connection.OpenAsync(cancellationToken);
        return await connection.QuerySingleAsync<int>(InstitutionCommand(
            "dbo.Institution_Update",
            institution,
            cancellationToken)) > 0;
    }

    public async Task<bool> DeleteAsync(
        Guid institutionId,
        CancellationToken cancellationToken = default)
    {
        await using var connection = connectionFactory.CreateConnection();
        await connection.OpenAsync(cancellationToken);
        return await connection.QuerySingleAsync<int>(new CommandDefinition(
            "dbo.Institution_Delete",
            new { InstitutionId = institutionId },
            commandType: CommandType.StoredProcedure,
            cancellationToken: cancellationToken)) > 0;
    }

    private static CommandDefinition InstitutionCommand(
        string procedureName,
        Institution institution,
        CancellationToken cancellationToken) =>
        new(
            procedureName,
            new
            {
                institution.InstitutionId,
                institution.Name,
                institution.ShortName,
                institution.Slug,
                institution.InstitutionCode,
                institution.InstitutionType,
                institution.ControlType,
                institution.Accreditation,
                institution.FoundedYear,
                institution.AddressLine1,
                institution.AddressLine2,
                institution.City,
                institution.StateProvince,
                institution.PostalCode,
                institution.CountryCode,
                institution.Region,
                institution.CampusSetting,
                institution.Latitude,
                institution.Longitude,
                institution.WebsiteUrl,
                institution.AdmissionsUrl,
                institution.FinancialAidUrl,
                institution.ApplicationUrl,
                institution.CatalogUrl,
                institution.AdmissionsEmail,
                institution.AdmissionsPhone,
                institution.Description,
                institution.MissionStatement,
                institution.LogoUrl,
                institution.HeroImageUrl,
                institution.UndergraduateEnrollment,
                institution.GraduateEnrollment,
                institution.AcceptanceRate,
                institution.GraduationRate,
                institution.RetentionRate,
                institution.SatScoreLow,
                institution.SatScoreHigh,
                institution.ActScoreLow,
                institution.ActScoreHigh,
                institution.InStateTuition,
                institution.OutOfStateTuition,
                institution.RoomAndBoardCost,
                institution.AverageNetPrice,
                institution.DegreesOffered,
                institution.PopularMajors,
                institution.HasOnlinePrograms,
                institution.IsActive
            },
            commandType: CommandType.StoredProcedure,
            cancellationToken: cancellationToken);
}
