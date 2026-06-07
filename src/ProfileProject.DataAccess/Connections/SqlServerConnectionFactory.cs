using System.Data.Common;
using Microsoft.Data.SqlClient;

namespace ProfileProject.DataAccess.Connections;

internal sealed class SqlServerConnectionFactory(string connectionString) : IDbConnectionFactory
{
    public DbConnection CreateConnection() => new SqlConnection(connectionString);
}
