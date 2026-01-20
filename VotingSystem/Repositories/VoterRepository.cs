using KQZConsoleApp.Models;
using Npgsql;
using System.Collections.Generic;
using VotingSystem.Repositories;

namespace KQZConsoleApp.Repositories
{
    public class VoterRepository
    {
        public List<Voter> GetAll()
        {
            var voters = new List<Voter>();

            using (var conn = DbConnectionFactory.CreateConnection())
            {
                conn.Open();

                string sql = "SELECT voter_id, first_name, last_name, personal_number, birth_date, gender, municipality_id FROM voters ORDER BY voter_id";

                using (var cmd = new NpgsqlCommand(sql, (NpgsqlConnection)conn))
                using (var reader = cmd.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        voters.Add(new Voter
                        {
                            VoterId = reader.GetInt32(0),
                            FirstName = reader.GetString(1),
                            LastName = reader.GetString(2),
                            PersonalNumber = reader.GetString(3),
                            BirthDate = reader.GetDateTime(4),
                            Gender = reader.GetString(5),
                            MunicipalityId = reader.GetInt32(6)
                        });
                    }
                }
            }

            return voters;
        }

        public void Create(Voter voter)
        {
            using (var conn = DbConnectionFactory.CreateConnection())
            {
                conn.Open();

                string sql = @"
                    INSERT INTO voters (first_name, last_name, personal_number, birth_date, gender, municipality_id)
                    VALUES (@fn, @ln, @pn, @bd, @g, @mid);
                ";

                using (var cmd = new NpgsqlCommand(sql, (NpgsqlConnection)conn))
                {
                    cmd.Parameters.AddWithValue("fn", voter.FirstName);
                    cmd.Parameters.AddWithValue("ln", voter.LastName);
                    cmd.Parameters.AddWithValue("pn", voter.PersonalNumber);
                    cmd.Parameters.AddWithValue("bd", voter.BirthDate);
                    cmd.Parameters.AddWithValue("g", voter.Gender);
                    cmd.Parameters.AddWithValue("mid", voter.MunicipalityId);

                    cmd.ExecuteNonQuery();
                }
            }
        }
    }
}
