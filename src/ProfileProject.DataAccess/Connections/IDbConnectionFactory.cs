using System.Data.Common;

namespace ProfileProject.DataAccess.Connections;

public interface IDbConnectionFactory
{
    DbConnection CreateConnection();
}
