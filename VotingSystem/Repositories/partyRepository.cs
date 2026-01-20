using KQZConsoleApp.Models;
using Npgsql;
using System.Collections.Generic;
using VotingSystem.Repositories;

namespace KQZConsoleApp.Repositories
{
    public class PartyRepository
    {
        public List<Party> GetAll()
        {
            var list = new List<Party>();

            using (var conn = DbConnectionFactory.CreateConnection())
            {
                conn.Open();

                string sql = "SELECT party_id, name, founded_year FROM political_parties ORDER BY party_id";

                using (var cmd = new NpgsqlCommand(sql, (NpgsqlConnection)conn))
                using (var reader = cmd.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        list.Add(new Party
                        {
                            PartyId = reader.GetInt32(0),
                            Name = reader.GetString(1),
                            FoundedYear = reader.GetInt32(2)
                        });
                    }
                }
            }

            return list;
        }

        public void Create(Party party)
        {
            using (var conn = DbConnectionFactory.CreateConnection())
            {
                conn.Open();

                string sql = @"
                    INSERT INTO political_parties (name, founded_year)
                    VALUES (@name, @year);
                ";

                using (var cmd = new NpgsqlCommand(sql, (NpgsqlConnection)conn))
                {
                    cmd.Parameters.AddWithValue("name", party.Name);
                    cmd.Parameters.AddWithValue("year", party.FoundedYear);

                    cmd.ExecuteNonQuery();
                }
            }
        }
        public void Delete(int partyId)
        {
            using (var conn = DbConnectionFactory.CreateConnection())
            {
                conn.Open();
                string sql = "DELETE FROM political_parties WHERE party_id = @id";

                using (var cmd = new NpgsqlCommand(sql, (NpgsqlConnection)conn))
                {
                    cmd.Parameters.AddWithValue("id", partyId);
                    cmd.ExecuteNonQuery();
                }
            }
        }

    }
}
