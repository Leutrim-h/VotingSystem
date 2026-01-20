using Npgsql;
using System.Configuration;

namespace KQZConsoleApp.Services
{
    public static class Database
    {
        public static NpgsqlConnection GetConnection()
        {
            // connection string from App.config
            string connStr = ConfigurationManager.ConnectionStrings["KQZDb"].ConnectionString;
            return new NpgsqlConnection(connStr);
        }
    }
}
