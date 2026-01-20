using System.Configuration;
using Npgsql;
using System.Data;

namespace VotingSystem.Repositories
{
    public static class DbConnectionFactory
    {
        public static IDbConnection CreateConnection()
        {
            string connString = ConfigurationManager.ConnectionStrings["VotingSystem_DB"].ConnectionString;
            return new NpgsqlConnection(connString);
        }
    }
}
