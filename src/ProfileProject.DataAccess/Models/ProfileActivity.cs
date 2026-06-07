namespace ProfileProject.DataAccess.Models;

public sealed class ProfileActivity
{
    public Guid ProfileActivityId { get; set; }
    public Guid ProfileId { get; set; }
    public string ActivityName { get; set; } = string.Empty;
    public string? OrganizationName { get; set; }
    public string? PositionTitle { get; set; }
    public string? Description { get; set; }
    public string GradeLevels { get; set; } = string.Empty;
    public decimal? HoursPerWeek { get; set; }
    public short? WeeksPerYear { get; set; }
    public bool IntendsToContinue { get; set; }
    public int DisplayOrder { get; set; }
}
