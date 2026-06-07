using ProfileProject.DataAccess.Models;

namespace ProfileProject.DataAccess.Abstractions;

public interface IInstitutionAccessor
{
    Task<Institution?> GetByIdAsync(Guid institutionId, CancellationToken cancellationToken = default);
    Task<IReadOnlyList<Institution>> SearchAsync(
        InstitutionSearch search,
        CancellationToken cancellationToken = default);
    Task<Guid> CreateAsync(Institution institution, CancellationToken cancellationToken = default);
    Task<bool> UpdateAsync(Institution institution, CancellationToken cancellationToken = default);
    Task<bool> DeleteAsync(Guid institutionId, CancellationToken cancellationToken = default);
}
