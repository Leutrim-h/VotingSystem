using KQZConsoleApp.Models;
using Npgsql;
using System;
using System.Collections.Generic;
using VotingSystem.Repositories;

namespace KQZConsoleApp.Repositories
{
    public class VoteRepository
    {
        public List<Vote> GetAll()
        {
            var votes = new List<Vote>();

            using (var conn = DbConnectionFactory.CreateConnection())
            {
                conn.Open();

                string sql = "SELECT vote_id, voter_id, party_id, candidate1_id, candidate2_id, vote_date FROM votes ORDER BY vote_id";

                using (var cmd = new NpgsqlCommand(sql, (NpgsqlConnection)conn))
                using (var reader = cmd.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        votes.Add(new Vote
                        {
                            VoteId = reader.GetInt32(0),
                            VoterId = reader.GetInt32(1),
                            PartyId = reader.GetInt32(2),
                            Candidate1Id = reader.GetInt32(3),
                            Candidate2Id = reader.GetInt32(4),
                            VoteDate = reader.GetDateTime(5)
                        });
                    }
                }
            }

            return votes;
        }

        public void Create(Vote vote)
        {
            using (var conn = DbConnectionFactory.CreateConnection())
            {
                conn.Open();

                string sql = @"
                    INSERT INTO votes (voter_id, party_id, candidate1_id, candidate2_id, vote_date)
                    VALUES (@voter, @party, @c1, @c2, NOW());
                ";

                using (var cmd = new NpgsqlCommand(sql, (NpgsqlConnection)conn))
                {
                    cmd.Parameters.AddWithValue("voter", vote.VoterId);
                    cmd.Parameters.AddWithValue("party", vote.PartyId);
                    cmd.Parameters.AddWithValue("c1", vote.Candidate1Id);
                    cmd.Parameters.AddWithValue("c2", vote.Candidate2Id);

                    cmd.ExecuteNonQuery();
                }
            }
        }

        public bool ExistsByVoterId(int voterId)
        {
            using (var conn = DbConnectionFactory.CreateConnection())
            {
                conn.Open();

                string sql = "SELECT COUNT(*) FROM votes WHERE voter_id = @voterId";

                using (var cmd = new NpgsqlCommand(sql, (NpgsqlConnection)conn))
                {
                    cmd.Parameters.AddWithValue("voterId", voterId);
                    int count = Convert.ToInt32(cmd.ExecuteScalar());
                    return count > 0;
                }
            }
        }
    }
}
