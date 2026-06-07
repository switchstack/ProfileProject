using ProfileProject.DataAccess.Models;

namespace ProfileProject.DataAccess.Abstractions;

public interface IProfileAccessor
{
    Task<Profile?> GetByIdAsync(Guid profileId, CancellationToken cancellationToken = default);
    Task<Guid> CreateAsync(Profile profile, CancellationToken cancellationToken = default);
    Task<bool> UpdateAsync(Profile profile, CancellationToken cancellationToken = default);
    Task<bool> DeleteAsync(Guid profileId, CancellationToken cancellationToken = default);
}
