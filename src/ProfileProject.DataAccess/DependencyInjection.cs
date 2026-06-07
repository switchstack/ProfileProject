using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.DependencyInjection;
using ProfileProject.DataAccess.Abstractions;
using ProfileProject.DataAccess.Accessors;
using ProfileProject.DataAccess.Connections;

namespace ProfileProject.DataAccess;

public static class DependencyInjection
{
    public static IServiceCollection AddDataAccess(
        this IServiceCollection services,
        IConfiguration configuration)
    {
        var connectionString = configuration.GetConnectionString("ProfileProject");
        if (string.IsNullOrWhiteSpace(connectionString))
        {
            throw new InvalidOperationException(
                "Connection string 'ConnectionStrings:ProfileProject' is required.");
        }

        services.AddSingleton<IDbConnectionFactory>(
            new SqlServerConnectionFactory(connectionString));
        services.AddScoped<IProfileAccessor, ProfileAccessor>();
        services.AddScoped<IInstitutionAccessor, InstitutionAccessor>();

        return services;
    }
}
