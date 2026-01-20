using KQZConsoleApp.Models;
using KQZConsoleApp.Repositories;
using System;

namespace KQZConsoleApp.Services
{
    public class VotingService
    {
        private readonly VoteRepository voteRepo;
        private readonly CandidateRepository candidateRepo;
        private readonly VoterRepository voterRepo;

        public VotingService()
        {
            voteRepo = new VoteRepository();
            candidateRepo = new CandidateRepository();
            voterRepo = new VoterRepository();
        }

        public void Vote(int voterId, int candidate1Id, int candidate2Id)
        {
            // RREGULLA 1: votuesi nuk mund te votoje 2 here
            if (voteRepo.ExistsByVoterId(voterId))
                throw new InvalidOperationException("This voter already voted.");

            // RREGULLA 2: kandidatët duhet te jene nga e njejta parti
            var c1 = candidateRepo.GetById(candidate1Id);
            var c2 = candidateRepo.GetById(candidate2Id);

            if (c1 == null || c2 == null)
                throw new InvalidOperationException("One or both candidates do not exist.");

            if (c1.PartyId != c2.PartyId)  //error
                throw new InvalidOperationException("Candidates must be from the same party.");

            // RREGULLA 3: nuk lejohet vote pa kandidat 1 & 2
            if (candidate1Id <= 0 || candidate2Id <= 0)
                throw new InvalidOperationException("Both candidates must be selected.");

            // nese te gjitha mir, krijo vote
            var vote = new Vote
            {
                VoterId = voterId,
                PartyId = c1.PartyId,  //error
                Candidate1Id = candidate1Id,
                Candidate2Id = candidate2Id
            };

            voteRepo.Create(vote);
        }
    }
}
