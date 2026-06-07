namespace ProfileProject.DataAccess.Models;

public sealed record InstitutionSearch(
    string? SearchText = null,
    string? StateProvince = null,
    string? InstitutionType = null,
    string? ControlType = null,
    int Offset = 0,
    int PageSize = 25);
