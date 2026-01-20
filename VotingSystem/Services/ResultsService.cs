using KQZConsoleApp.Models;
using Npgsql;
using System;
using VotingSystem.Repositories;

namespace KQZConsoleApp.Services
{
    public class ResultsService
    {
        // 1) Votes per Party
        public void PrintVotesPerParty()
        {
            using (var conn = DbConnectionFactory.CreateConnection())
            {
                conn.Open();

                string sql = @"
                    SELECT p.party_id, p.name, COUNT(v.vote_id) AS votes
                    FROM political_parties p
                    LEFT JOIN votes v ON v.party_id = p.party_id
                    GROUP BY p.party_id, p.name
                    ORDER BY votes DESC;
                ";

                using (var cmd = new NpgsqlCommand(sql, (NpgsqlConnection)conn))
                using (var reader = cmd.ExecuteReader())
                {
                    Console.WriteLine("\n=== VOTES PER PARTY ===\n");

                    while (reader.Read())
                    {
                        Console.WriteLine(
                            $"{reader.GetInt32(0)}. {reader.GetString(1)} -> {reader.GetInt64(2)} votes"
                        );
                    }
                }
            }

            Console.WriteLine("\nPress any key to continue...");
            Console.ReadKey();
        }

        // 2) Top Candidates per Party
        public void PrintTopCandidates()
        {
            using (var conn = DbConnectionFactory.CreateConnection())
            {
                conn.Open();

                string sql = @"
                    SELECT 
                        p.name AS party_name,
                        c.first_name,
                        c.last_name,
                        COUNT(v.vote_id) AS votes
                    FROM candidates c
                    JOIN political_parties p ON c.party_id = p.party_id
                    LEFT JOIN votes v 
                        ON (v.candidate1_id = c.candidate_id 
                        OR v.candidate2_id = c.candidate_id)
                    GROUP BY p.name, c.first_name, c.last_name
                    ORDER BY p.name, votes DESC;
                ";

                using (var cmd = new NpgsqlCommand(sql, (NpgsqlConnection)conn))
                using (var reader = cmd.ExecuteReader())
                {
                    Console.WriteLine("\n=== TOP CANDIDATES PER PARTY ===\n");

                    while (reader.Read())
                    {
                        Console.WriteLine(
                            $"{reader.GetString(0)} -> {reader.GetString(1)} {reader.GetString(2)} : {reader.GetInt64(3)} votes"
                        );
                    }
                }
            }

            Console.WriteLine("\nPress any key to continue...");
            Console.ReadKey();
        }

        // 3) Voter Participation %
        public void PrintVoterParticipation()
        {
            using (var conn = DbConnectionFactory.CreateConnection())
            {
                conn.Open();

                string sqlTotal = "SELECT COUNT(*) FROM voters;";
                string sqlVoted = "SELECT COUNT(DISTINCT voter_id) FROM votes;";

                int total;
                int voted;

                using (var cmd = new NpgsqlCommand(sqlTotal, (NpgsqlConnection)conn))
                    total = Convert.ToInt32(cmd.ExecuteScalar());

                using (var cmd = new NpgsqlCommand(sqlVoted, (NpgsqlConnection)conn))
                    voted = Convert.ToInt32(cmd.ExecuteScalar());

                double percent = total == 0 ? 0 : voted * 100.0 / total;

                Console.WriteLine("\n=== VOTER PARTICIPATION ===\n");
                Console.WriteLine($"Total voters       : {total}");
                Console.WriteLine($"Voters who voted   : {voted}");
                Console.WriteLine($"Participation rate : {percent:0.00}%");
            }

            Console.WriteLine("\nPress any key to continue...");
            Console.ReadKey();
        }

        // 4) Export votes to CSV
        public void ExportVotesToCsv()
        {
            using (var conn = DbConnectionFactory.CreateConnection())
            {
                conn.Open();

                string sql = @"
                    SELECT vote_id, voter_id, party_id, candidate1_id, candidate2_id, vote_date
                    FROM votes
                    ORDER BY vote_id;
                ";

                using (var cmd = new NpgsqlCommand(sql, (NpgsqlConnection)conn))
                using (var reader = cmd.ExecuteReader())
                {
                    string folderPath = "exports";

                    if (!System.IO.Directory.Exists(folderPath))
                        System.IO.Directory.CreateDirectory(folderPath);

                    string filePath = System.IO.Path.Combine(folderPath, "votes.csv");

                    using (var writer = new System.IO.StreamWriter(filePath))
                    {
                        writer.WriteLine("VoteId,VoterId,PartyId,Candidate1Id,Candidate2Id,VoteDate");

                        while (reader.Read())
                        {
                            writer.WriteLine(
                                $"{reader.GetInt32(0)}," +
                                $"{reader.GetInt32(1)}," +
                                $"{reader.GetInt32(2)}," +
                                $"{reader.GetInt32(3)}," +
                                $"{reader.GetInt32(4)}," +
                                $"{reader.GetDateTime(5)}"
                            );
                        }
                    }
                }
            }

            Console.WriteLine("\nCSV exported successfully to exports/votes.csv!");
            Console.ReadKey();
        }
    }
}
