using System.Data;
using System.Data.Common;
using Dapper;
using ProfileProject.DataAccess.Abstractions;
using ProfileProject.DataAccess.Connections;
using ProfileProject.DataAccess.Models;
using ProfileProject.DataAccess.Validation;

namespace ProfileProject.DataAccess.Accessors;

internal sealed class ProfileAccessor(IDbConnectionFactory connectionFactory) : IProfileAccessor
{
    public async Task<Profile?> GetByIdAsync(
        Guid profileId,
        CancellationToken cancellationToken = default)
    {
        await using var connection = connectionFactory.CreateConnection();
        await connection.OpenAsync(cancellationToken);

        var command = new CommandDefinition(
            "dbo.Profile_GetById",
            new { ProfileId = profileId },
            commandType: CommandType.StoredProcedure,
            cancellationToken: cancellationToken);

        using var results = await connection.QueryMultipleAsync(command);
        var profile = await results.ReadSingleOrDefaultAsync<Profile>();
        if (profile is null)
        {
            return null;
        }

        profile.Activities = (await results.ReadAsync<ProfileActivity>()).AsList();
        profile.Honors = (await results.ReadAsync<ProfileHonor>()).AsList();
        return profile;
    }

    public async Task<Guid> CreateAsync(
        Profile profile,
        CancellationToken cancellationToken = default)
    {
        DataModelValidator.Validate(profile);
        profile.ProfileId = profile.ProfileId == Guid.Empty ? Guid.NewGuid() : profile.ProfileId;

        await using var connection = connectionFactory.CreateConnection();
        await connection.OpenAsync(cancellationToken);
        await using var transaction = await connection.BeginTransactionAsync(cancellationToken);

        try
        {
            await connection.ExecuteAsync(ProfileCommand(
                "dbo.Profile_Create",
                profile,
                transaction,
                cancellationToken));
            await ReplaceChildrenAsync(connection, transaction, profile, cancellationToken);
            await transaction.CommitAsync(cancellationToken);
            return profile.ProfileId;
        }
        catch
        {
            await transaction.RollbackAsync(CancellationToken.None);
            throw;
        }
    }

    public async Task<bool> UpdateAsync(
        Profile profile,
        CancellationToken cancellationToken = default)
    {
        DataModelValidator.Validate(profile);
        if (profile.ProfileId == Guid.Empty)
        {
            throw new ArgumentException("ProfileId is required.", nameof(profile));
        }

        await using var connection = connectionFactory.CreateConnection();
        await connection.OpenAsync(cancellationToken);
        await using var transaction = await connection.BeginTransactionAsync(cancellationToken);

        try
        {
            var affected = await connection.QuerySingleAsync<int>(ProfileCommand(
                "dbo.Profile_Update",
                profile,
                transaction,
                cancellationToken));
            if (affected == 0)
            {
                await transaction.RollbackAsync(cancellationToken);
                return false;
            }

            await ReplaceChildrenAsync(connection, transaction, profile, cancellationToken);
            await transaction.CommitAsync(cancellationToken);
            return true;
        }
        catch
        {
            await transaction.RollbackAsync(CancellationToken.None);
            throw;
        }
    }

    public async Task<bool> DeleteAsync(
        Guid profileId,
        CancellationToken cancellationToken = default)
    {
        await using var connection = connectionFactory.CreateConnection();
        await connection.OpenAsync(cancellationToken);
        return await connection.QuerySingleAsync<int>(new CommandDefinition(
            "dbo.Profile_Delete",
            new { ProfileId = profileId },
            commandType: CommandType.StoredProcedure,
            cancellationToken: cancellationToken)) > 0;
    }

    private static async Task ReplaceChildrenAsync(
        DbConnection connection,
        DbTransaction transaction,
        Profile profile,
        CancellationToken cancellationToken)
    {
        await connection.ExecuteAsync(new CommandDefinition(
            "dbo.ProfileActivity_DeleteByProfileId",
            new { profile.ProfileId },
            transaction,
            commandType: CommandType.StoredProcedure,
            cancellationToken: cancellationToken));
        await connection.ExecuteAsync(new CommandDefinition(
            "dbo.ProfileHonor_DeleteByProfileId",
            new { profile.ProfileId },
            transaction,
            commandType: CommandType.StoredProcedure,
            cancellationToken: cancellationToken));

        for (var index = 0; index < profile.Activities.Count; index++)
        {
            var activity = profile.Activities[index];
            activity.ProfileActivityId = activity.ProfileActivityId == Guid.Empty
                ? Guid.NewGuid()
                : activity.ProfileActivityId;
            activity.ProfileId = profile.ProfileId;
            activity.DisplayOrder = index;

            await connection.ExecuteAsync(new CommandDefinition(
                "dbo.ProfileActivity_Create",
                activity,
                transaction,
                commandType: CommandType.StoredProcedure,
                cancellationToken: cancellationToken));
        }

        for (var index = 0; index < profile.Honors.Count; index++)
        {
            var honor = profile.Honors[index];
            honor.ProfileHonorId = honor.ProfileHonorId == Guid.Empty
                ? Guid.NewGuid()
                : honor.ProfileHonorId;
            honor.ProfileId = profile.ProfileId;
            honor.DisplayOrder = index;

            await connection.ExecuteAsync(new CommandDefinition(
                "dbo.ProfileHonor_Create",
                honor,
                transaction,
                commandType: CommandType.StoredProcedure,
                cancellationToken: cancellationToken));
        }
    }

    private static CommandDefinition ProfileCommand(
        string procedureName,
        Profile profile,
        DbTransaction transaction,
        CancellationToken cancellationToken) =>
        new(
            procedureName,
            new
            {
                profile.ProfileId,
                profile.FirstName,
                profile.MiddleName,
                profile.LastName,
                profile.PreferredName,
                profile.DateOfBirth,
                profile.Email,
                profile.Phone,
                profile.AddressLine1,
                profile.AddressLine2,
                profile.City,
                profile.StateProvince,
                profile.PostalCode,
                profile.CountryCode,
                profile.CitizenshipStatus,
                profile.CountryOfCitizenshipCode,
                profile.ResidencyState,
                profile.IsFirstGenerationStudent,
                profile.IsVeteran,
                profile.GenderIdentity,
                profile.Pronouns,
                profile.HighSchoolName,
                profile.HighSchoolCode,
                profile.HighSchoolCity,
                profile.HighSchoolStateProvince,
                profile.HighSchoolCountryCode,
                profile.ExpectedGraduationDate,
                profile.GradePointAverage,
                profile.GradePointAverageScale,
                profile.ClassRank,
                profile.ClassSize,
                profile.CurriculumType,
                profile.IsTestOptional,
                profile.SatTotalScore,
                profile.ActCompositeScore,
                profile.IntendedStartTerm,
                profile.IntendedStartYear,
                profile.IntendedDegreeType,
                profile.IntendedMajor,
                profile.PersonalStatement,
                profile.AdditionalInformation,
                profile.ApplicationStatus
            },
            transaction,
            commandType: CommandType.StoredProcedure,
            cancellationToken: cancellationToken);
}
