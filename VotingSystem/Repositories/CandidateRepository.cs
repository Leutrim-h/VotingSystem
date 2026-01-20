using KQZConsoleApp.Models;
using Npgsql;
using System.Collections.Generic;
using VotingSystem.Repositories;

namespace KQZConsoleApp.Repositories
{
    public class CandidateRepository
    {
        public List<Candidate> GetAll()
        {
            var list = new List<Candidate>();

            using (var conn = DbConnectionFactory.CreateConnection())
            {
                conn.Open();

                string sql = "SELECT candidate_id, first_name, last_name, birth_date, party_id FROM candidates ORDER BY candidate_id";

                using (var cmd = new NpgsqlCommand(sql, (NpgsqlConnection)conn))
                using (var reader = cmd.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        list.Add(new Candidate
                        {
                            CandidateId = reader.GetInt32(0),
                            FirstName = reader.GetString(1),
                            LastName = reader.GetString(2),
                            BirthDate = reader.GetDateTime(3),
                            PartyId = reader.GetInt32(4)   // <-- shto
                        });
                    }
                }
            }

            return list;
        }

        public void Create(Candidate candidate)
        {
            using (var conn = DbConnectionFactory.CreateConnection())
            {
                conn.Open();

                string sql = @"
                    INSERT INTO candidates (first_name, last_name, birth_date, party_id)
                    VALUES (@fn, @ln, @bd, @pid);
                ";

                using (var cmd = new NpgsqlCommand(sql, (NpgsqlConnection)conn))
                {
                    cmd.Parameters.AddWithValue("fn", candidate.FirstName);
                    cmd.Parameters.AddWithValue("ln", candidate.LastName);
                    cmd.Parameters.AddWithValue("bd", candidate.BirthDate);
                    cmd.Parameters.AddWithValue("pid", candidate.PartyId); // <-- shto

                    cmd.ExecuteNonQuery();
                }
            }
        }

        public Candidate GetById(int id)
        {
            using (var conn = DbConnectionFactory.CreateConnection())
            {
                conn.Open();
                string sql = "SELECT candidate_id, first_name, last_name, birth_date, party_id FROM candidates WHERE candidate_id = @id";

                using (var cmd = new NpgsqlCommand(sql, (NpgsqlConnection)conn))
                {
                    cmd.Parameters.AddWithValue("id", id);
                    using (var reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            return new Candidate
                            {
                                CandidateId = reader.GetInt32(0),
                                FirstName = reader.GetString(1),
                                LastName = reader.GetString(2),
                                BirthDate = reader.GetDateTime(3),
                                PartyId = reader.GetInt32(4)  // <-- shto
                            };
                        }
                    }
                }
            }
            return null;
        }
        public void Delete(int candidateId)
        {
            using (var conn = DbConnectionFactory.CreateConnection())
            {
                conn.Open();
                string sql = "DELETE FROM candidates WHERE candidate_id = @id";

                using (var cmd = new NpgsqlCommand(sql, (NpgsqlConnection)conn))
                {
                    cmd.Parameters.AddWithValue("id", candidateId);
                    cmd.ExecuteNonQuery();
                }
            }
        }

    }
}
