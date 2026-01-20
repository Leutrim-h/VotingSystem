using System;

namespace KQZConsoleApp.Models
{
    public class Voter : Person
    {
        public int VoterId { get; set; }
        public string PersonalNumber { get; set; }
        public DateTime BirthDate { get; set; }
        public string Gender { get; set; }
        public int MunicipalityId { get; set; }
    }
}

