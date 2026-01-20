using KQZConsoleApp.Models;
using Npgsql;
using System.Collections.Generic;
using VotingSystem.Repositories;

namespace KQZConsoleApp.Repositories
{
    public class ResultsRepository
    {
        public List<PartyVotesResult> GetVotesPerParty()
        {
            var results = new List<PartyVotesResult>();

            using (var conn = DbConnectionFactory.CreateConnection())
            {
                conn.Open();

                string sql = @"
                    SELECT 
                        p.party_id,
                        p.name,
                        COUNT(v.vote_id) AS total_votes
                    FROM political_parties p
                    LEFT JOIN votes v ON v.party_id = p.party_id
                    GROUP BY p.party_id, p.name
                    ORDER BY total_votes DESC;
                ";

                using (var cmd = new NpgsqlCommand(sql, (NpgsqlConnection)conn))
                using (var reader = cmd.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        results.Add(new PartyVotesResult
                        {
                            PartyId = reader.GetInt32(0),
                            PartyName = reader.GetString(1),
                            TotalVotes = reader.GetInt32(2)
                        });
                    }
                }
            }

            return results;
        }
    }
}
