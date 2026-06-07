namespace ProfileProject.DataAccess.Models;

public sealed class ProfileHonor
{
    public Guid ProfileHonorId { get; set; }
    public Guid ProfileId { get; set; }
    public string HonorName { get; set; } = string.Empty;
    public string RecognitionLevel { get; set; } = string.Empty;
    public string GradeLevels { get; set; } = string.Empty;
    public string? Description { get; set; }
    public int DisplayOrder { get; set; }
}
