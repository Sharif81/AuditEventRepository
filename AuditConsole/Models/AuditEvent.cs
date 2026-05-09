using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace AuditConsole.Models
{
    public class AuditEvent
    {
        public int RowNum { get; set; }
        public int EventId { get; set; }
        public DateTime OccurredUtc { get; set; }
        public string Username { get; set; }
        public string SourceIP { get; set; }
        public string EventType { get; set; }
        public string Outcome { get; set; }
        public string Message { get; set; }
        public DateTime CreatedUtc { get; set; }
    }
}