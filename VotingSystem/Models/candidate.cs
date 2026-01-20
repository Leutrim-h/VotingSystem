using System;

namespace KQZConsoleApp.Models
{
    public class Candidate : Person
    {
        public int CandidateId { get; set; }
        public DateTime BirthDate { get; set; }
        public int PartyId { get; set; }

    }
}
