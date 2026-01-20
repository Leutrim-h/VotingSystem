using KQZConsoleApp.Models;
using KQZConsoleApp.Repositories;
using KQZConsoleApp.Services;
using System;
using System.Threading.Tasks;

namespace KQZConsoleApp.UI
{
    public class Menu
    {
        private readonly ResultsService resultsService = new ResultsService();

        public async Task StartAsync()
        {
            while (true)
            {
                Console.Clear();
                Console.WriteLine("=== KQZ SYSTEM ===");
                Console.WriteLine("1. Manage Voters");
                Console.WriteLine("2. Manage Candidates");
                Console.WriteLine("3. Manage Votes");
                Console.WriteLine("4. Results");
                Console.WriteLine("5. Export Results to CSV");
                Console.WriteLine("6. Manage Parties");
                Console.WriteLine("0. Exit");

                Console.Write("Choose: ");
                var option = Console.ReadLine();

                switch (option)
                {
                    case "1":
                        VoterMenu();
                        break;
                    case "2":
                        CandidateMenu();
                        break;
                    case "3":
                        VoteMenu();
                        break;
                    case "4":
                        new ResultsMenu().Start();
                        break;
                    case "5":
                        resultsService.ExportVotesToCsv(); //error
                        break;
                        case "6":
                        PartyMenu();
                        break;
                    case "0":
                        return;
                    default:
                        Console.WriteLine("Invalid option. Press any key.");
                        Console.ReadKey();
                        break;
                }
            }
        }


        private void VoterMenu()
        {
            var repo = new VoterRepository();

            while (true)
            {
                Console.Clear();
                Console.WriteLine("=== VOTERS ===");
                Console.WriteLine("1. List Voters");
                Console.WriteLine("2. Add Voter");
                Console.WriteLine("0. Back");

                Console.Write("Choose: ");
                var option = Console.ReadLine();

                switch (option)
                {
                    case "1":
                        var voters = repo.GetAll();
                        foreach (var v in voters)
                            Console.WriteLine($"{v.VoterId}. {v.FirstName} {v.LastName}");
                        Console.WriteLine("Press any key.");
                        Console.ReadKey();
                        break;

                    case "2":
                        Console.Write("First name: ");
                        var fn = Console.ReadLine();
                        Console.Write("Last name: ");
                        var ln = Console.ReadLine();

                        var newV = new Voter
                        {
                            FirstName = fn,
                            LastName = ln,
                            PersonalNumber = "0000000000",
                            BirthDate = DateTime.Now.AddYears(-20),
                            Gender = "M",
                            MunicipalityId = 1
                        };

                        repo.Create(newV);
                        Console.WriteLine("Added!");
                        Console.ReadKey();
                        break;

                    case "0":
                        return;
                    default:
                        Console.WriteLine("Invalid option.");
                        Console.ReadKey();
                        break;
                }
            }
        }

        private void CandidateMenu()
        {
            var repo = new CandidateRepository();
            var partyRepo = new PartyRepository();

            while (true)
            {
                Console.Clear();
                Console.WriteLine("=== CANDIDATES ===");
                Console.WriteLine("1. List Candidates");
                Console.WriteLine("2. Add Candidate");
                Console.WriteLine("3. Delete Candidate");
                Console.WriteLine("0. Back");

                Console.Write("Choose: ");
                var option = Console.ReadLine();

                switch (option)
                {
                    case "1":
                        var list = repo.GetAll();
                        foreach (var c in list)
                            Console.WriteLine($"{c.CandidateId}. {c.FirstName} {c.LastName}");
                        Console.WriteLine("Press any key.");
                        Console.ReadKey();
                        break;

                    case "2":
                        Console.Write("First name: ");
                        var fn = Console.ReadLine();
                        Console.Write("Last name: ");
                        var ln = Console.ReadLine();

                        // **1. List parties**
                        var parties = partyRepo.GetAll();
                        Console.WriteLine("Choose Party ID:");
                        foreach (var p in parties)
                            Console.WriteLine($"{p.PartyId}. {p.Name}");

                        int partyId;
                        while (!int.TryParse(Console.ReadLine(), out partyId))
                        {
                            Console.WriteLine("Invalid Party ID. Try again:");
                        }

                        var newC = new Candidate
                        {
                            FirstName = fn,
                            LastName = ln,
                            BirthDate = DateTime.Now.AddYears(-30),
                            PartyId = partyId   // **important**
                        };

                        repo.Create(newC);
                        Console.WriteLine("Added!");
                        Console.ReadKey();
                        break;

                    case "3":
                        Console.Write("Candidate ID to delete: ");
                        int delId = int.Parse(Console.ReadLine());
                        repo.Delete(delId);
                        Console.WriteLine("Candidate deleted!");
                        Console.ReadKey();
                        break;


                    case "0":
                        return;
                    default:
                        Console.WriteLine("Invalid option.");
                        Console.ReadKey();
                        break;
                }
            }
        }


        private async Task VoteMenu()
        {
            var votingService = new VotingService();

            while (true)
            {
                Console.Clear();
                Console.WriteLine("=== VOTES ===");
                Console.WriteLine("1. List Votes");
                Console.WriteLine("2. Add Vote");
                Console.WriteLine("0. Back");

                Console.Write("Choose: ");
                var option = Console.ReadLine();

                switch (option)
                {
                    case "1":
                        var votes = new VoteRepository().GetAll();
                        foreach (var v in votes)
                            Console.WriteLine($"{v.VoteId}. Voter {v.VoterId} - Party {v.PartyId} - Candidates {v.Candidate1Id}/{v.Candidate2Id} - Date {v.VoteDate}");
                        Console.WriteLine("Press any key.");
                        Console.ReadKey();
                        break;

                    case "2":
                        Console.Write("Enter voter ID: ");
                        int voterId = int.Parse(Console.ReadLine());

                        Console.Write("Candidate 1 ID: ");
                        int c1 = int.Parse(Console.ReadLine());

                        Console.Write("Candidate 2 ID: ");
                        int c2 = int.Parse(Console.ReadLine());

                        try
                        {
                            votingService.Vote(voterId, c1, c2);
                            Console.WriteLine("Vote added successfully!");
                        }
                        catch (Exception ex)
                        {
                            Console.WriteLine("Error: " + ex.Message);
                        }

                        Console.ReadKey();
                        break;

                    case "0":
                        return;
                    default:
                        Console.WriteLine("Invalid option.");
                        Console.ReadKey();
                        break;
                }
            }
        }
        private void PartyMenu()
        {
            var repo = new PartyRepository();

            while (true)
            {
                Console.Clear();
                Console.WriteLine("=== PARTIES ===");
                Console.WriteLine("1. List Parties");
                Console.WriteLine("2. Add Party");
                Console.WriteLine("3. Delete Party");
                Console.WriteLine("0. Back");

                Console.Write("Choose: ");
                var option = Console.ReadLine();

                switch (option)
                {
                    case "1":
                        var parties = new PartyRepository().GetAll();
                        foreach (var p in parties)
                            Console.WriteLine($"{p.PartyId}. {p.Name} ({p.FoundedYear})");
                        Console.ReadKey();
                        break;

                    case "2":
                        Console.Write("Party name: ");
                        var name = Console.ReadLine();

                        Console.Write("Founded year (ex: 1990): ");
                        int foundedYear;
                        while (!int.TryParse(Console.ReadLine(), out foundedYear))
                        {
                            Console.WriteLine("Invalid year. Try again:");
                        }

                        repo.Create(new Party
                        {
                            Name = name,
                            FoundedYear = foundedYear
                        });
                        Console.WriteLine("Party added!");
                        Console.ReadKey();
                        break;

                    case "3":
                        Console.Write("Party ID to delete: ");
                        int delPartyId = int.Parse(Console.ReadLine());
                        repo.Delete(delPartyId);
                        Console.WriteLine("Party deleted!");
                        Console.ReadKey();
                        break;

                    case "0":
                        return;
                    default:
                        Console.WriteLine("Invalid option.");
                        Console.ReadKey();
                        break;
                }
            }
        }

    }
}
