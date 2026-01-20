using System;
using KQZConsoleApp.Services;

namespace KQZConsoleApp.UI
{
    public class ResultsMenu
    {
        private readonly ResultsService resultsService = new ResultsService();

        public void Start()
        {
            while (true)
            {
                Console.Clear();
                Console.WriteLine("=== RESULTS ===");
                Console.WriteLine("1. Votes per Party");
                Console.WriteLine("2. Top Candidates per Party");
                Console.WriteLine("3. Voter Participation");
                Console.WriteLine("0. Back");

                Console.Write("Choose: ");
                var option = Console.ReadLine();

                switch (option)
                {
                    case "1":
                        resultsService.PrintVotesPerParty();
                        break;
                    case "2":
                        resultsService.PrintTopCandidates();
                        break;
                    case "3":
                        resultsService.PrintVoterParticipation();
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
