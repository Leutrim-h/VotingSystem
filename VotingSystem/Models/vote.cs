using System;

namespace KQZConsoleApp.Models
{
    public class Vote
    {
        public int VoteId { get; set; }
        public int VoterId { get; set; }
        public int PartyId { get; set; }
        public int Candidate1Id { get; set; }
        public int Candidate2Id { get; set; }
        public DateTime VoteDate { get; set; }
    }
}
