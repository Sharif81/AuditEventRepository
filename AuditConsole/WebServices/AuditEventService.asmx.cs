using AuditConsole.Models;
using AuditConsole.Repositories;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.Linq;
using System.Web;
using System.Web.Script.Serialization;
using System.Web.Script.Services;
using System.Web.Services;

namespace AuditConsole.WebServices
{
    public class AuditEventService : System.Web.Services.WebService
    {
        #region Create Audit Events
        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public void InsertUpdate_AuditEvents(string auditEvent)
        {
            AuditEvent data = JsonConvert.DeserializeObject<AuditEvent>(auditEvent);
            using (SqlConnection con = new SqlConnection(DBConnection.DataBaseConnection))
            {
                SqlCommand cmd = new SqlCommand("InsertUpdateAuditEvents", con);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.Add("@cmdtype", SqlDbType.VarChar).Value = data.EventId == 0 ? "NEW" : "UPDATE";
                cmd.Parameters.Add("@eventId", SqlDbType.Int).Value = data.EventId;                
                cmd.Parameters.Add("@occurredUtc", SqlDbType.DateTime2).Value = data.OccurredUtc;
                cmd.Parameters.Add("@username", SqlDbType.VarChar).Value = data.Username;
                cmd.Parameters.Add("@sourceIP", SqlDbType.VarChar).Value = data.SourceIP;
                cmd.Parameters.Add("@eventType", SqlDbType.VarChar).Value = data.EventType;
                cmd.Parameters.Add("@outcome", SqlDbType.VarChar).Value = data.Outcome;
                cmd.Parameters.Add("@message", SqlDbType.VarChar).Value = data.Message;
                cmd.Parameters.Add("@createdUtc", SqlDbType.DateTime2).Value = data.CreatedUtc;
                con.Open();
                if (cmd.ExecuteNonQuery() > 0)
                {
                    Context.Response.Write("Inserted");
                }
                else
                {
                    Context.Response.Write("Invalid");
                }


            }
        }
        #endregion


        #region Get All Audit Events
        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public void GetAll_AuditEvents(int iDisplayLength, int iDisplayStart, int iSortCol_0, string iSortDir_0, string sSearch)
        {
            int displayLength = iDisplayLength;
            int displayStart = iDisplayStart;
            int sortCol = iSortCol_0;
            string sortDir = iSortDir_0;
            string search = sSearch;

            List<AuditEvent> dataList = new List<AuditEvent>();
            int filteredCount = 0;

            using (SqlConnection con = new SqlConnection(DBConnection.DataBaseConnection))
            {
                SqlCommand cmd = new SqlCommand("GetAllAuditEvents", con);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.Add("@DisplayLength", SqlDbType.Int).Value = displayLength;
                cmd.Parameters.Add("@DisplayStart", SqlDbType.Int).Value = displayStart;
                cmd.Parameters.Add("@SortCol", SqlDbType.Int).Value = sortCol;
                cmd.Parameters.Add("@SortDir", SqlDbType.VarChar).Value = sortDir;
                cmd.Parameters.Add("@Search", SqlDbType.VarChar).Value = search;
                con.Open();
                SqlDataReader rdr = cmd.ExecuteReader();
                while (rdr.Read())
                {
                    AuditEvent obj = new AuditEvent();
                    obj.RowNum = Convert.ToInt32(rdr["RowNum"]);
                    filteredCount = Convert.ToInt32(rdr["TotalCount"]);
                    obj.EventId = Convert.ToInt32(rdr["EventId"]);
                    obj.OccurredUtc = Convert.ToDateTime(rdr["OccurredUtc"]);
                    obj.Username = rdr["Username"].ToString();
                    obj.SourceIP = rdr["SourceIp"].ToString();
                    obj.EventType = rdr["EventType"].ToString();
                    obj.Outcome = rdr["Outcome"].ToString();
                    obj.Message = rdr["Message"].ToString();
                    obj.CreatedUtc = Convert.ToDateTime(rdr["CreatedUtc"]);
                    dataList.Add(obj);
                }
            }

            string q = "SELECT COUNT(*) FROM AuditEvents";
            var result = new
            {
                iTotalRecords = GetTotalAuditEvent(q),
                iTotalDisplayRecords = filteredCount,
                aaData = dataList
            };

            JavaScriptSerializer js = new JavaScriptSerializer();
            Context.Response.Write(js.Serialize(result));
        }
        #endregion


        #region Audit Event Table Pagination
        private int GetTotalAuditEvent(string query)
        {
            int totalINVCount = 0;
            using (SqlConnection con = new SqlConnection(DBConnection.DataBaseConnection))
            {
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.CommandType = CommandType.Text;
                con.Open();
                totalINVCount = (int)cmd.ExecuteScalar();
            }
            return totalINVCount;
        }
        #endregion
    }
}
