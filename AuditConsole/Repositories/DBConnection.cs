using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;

namespace AuditConsole.Repositories
{
    public class DBConnection
    {
        static string constring = ConfigurationManager.ConnectionStrings["AuditDB"].ConnectionString;
        public static string DataBaseConnection
        {
            get { return constring; }
        }
    }
}