using System;
using System.Collections.Generic;
using System.Data;
using System.Data.OracleClient; // Note: This is deprecated but used in Web.config
using System.Configuration;
using System.Web.Script.Serialization;

namespace Dwad
{
    public partial class Dashboard : System.Web.UI.Page
    {
        public string GenreDataJson { get; set; }
        public string TicketStatusDataJson { get; set; }
        public string SalesTrendDataJson { get; set; }
        public string TopMoviesDataJson { get; set; }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDashboardData();
            }
        }

        private void LoadDashboardData()
        {
            // Sample data structure for Chart.js
            var genres = new Dictionary<string, int>();
            var ticketStatus = new Dictionary<string, int>();
            var salesTrends = new Dictionary<string, decimal>();
            var topMovies = new Dictionary<string, int>();

            try
            {
                string connString = ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString;
                using (OracleConnection conn = new OracleConnection(connString))
                {
                    conn.Open();

                    // 1. Fetch Genre Distribution
                    string genreQuery = "SELECT MOVIE_GENRE, COUNT(*) as COUNT FROM MOVIE GROUP BY MOVIE_GENRE";
                    using (OracleCommand cmd = new OracleCommand(genreQuery, conn))
                    using (OracleDataReader reader = cmd.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            genres[reader["MOVIE_GENRE"].ToString()] = Convert.ToInt32(reader["COUNT"]);
                        }
                    }

                    // 2. Fetch Ticket Status
                    string statusQuery = "SELECT TICKET_STATUS, COUNT(*) as COUNT FROM TICKET GROUP BY TICKET_STATUS";
                    using (OracleCommand cmd = new OracleCommand(statusQuery, conn))
                    using (OracleDataReader reader = cmd.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            ticketStatus[reader["TICKET_STATUS"].ToString()] = Convert.ToInt32(reader["COUNT"]);
                        }
                    }

                    // 3. Fetch Sales Trend (Last 7 days)
                    string salesQuery = "SELECT TO_CHAR(TICKET_BOOKING_TIME, 'YYYY-MM-DD') as BOOKING_DATE, SUM(TICKET_PRICE) as TOTAL_SALES " +
                                       "FROM TICKET GROUP BY TO_CHAR(TICKET_BOOKING_TIME, 'YYYY-MM-DD') " +
                                       "ORDER BY BOOKING_DATE DESC";
                    using (OracleCommand cmd = new OracleCommand(salesQuery, conn))
                    using (OracleDataReader reader = cmd.ExecuteReader())
                    {
                        int count = 0;
                        while (reader.Read() && count < 7)
                        {
                            salesTrends[reader["BOOKING_DATE"].ToString()] = Convert.ToDecimal(reader["TOTAL_SALES"]);
                            count++;
                        }
                    }

                    // 4. Fetch Top Performing Movies (Based on Ticket Sales Count)
                    string topMoviesQuery = "SELECT M.MOVIE_TITLE, COUNT(TU.TICKET_ID) as TICKET_COUNT " +
                                           "FROM MOVIE M " +
                                           "JOIN TICKET_USER TU ON M.MOVIE_ID = TU.MOVIE_ID " +
                                           "GROUP BY M.MOVIE_TITLE " +
                                           "ORDER BY TICKET_COUNT DESC";
                    using (OracleCommand cmd = new OracleCommand(topMoviesQuery, conn))
                    using (OracleDataReader reader = cmd.ExecuteReader())
                    {
                        int count = 0;
                        while (reader.Read() && count < 5)
                        {
                            topMovies[reader["MOVIE_TITLE"].ToString()] = Convert.ToInt32(reader["TICKET_COUNT"]);
                            count++;
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Fallback to Mock Data if DB fails (convenient for dev/demo)
                if (genres.Count == 0)
                {
                    genres.Add("Action", 15);
                    genres.Add("Comedy", 10);
                    genres.Add("Drama", 8);
                    genres.Add("Horror", 5);
                }
                if (ticketStatus.Count == 0)
                {
                    ticketStatus.Add("Booked", 45);
                    ticketStatus.Add("Cancelled", 5);
                    ticketStatus.Add("Pending", 10);
                }
                if (salesTrends.Count == 0)
                {
                    salesTrends.Add("2026-03-03", 1200);
                    salesTrends.Add("2026-03-04", 1500);
                    salesTrends.Add("2026-03-05", 1100);
                    salesTrends.Add("2026-03-06", 1800);
                    salesTrends.Add("2026-03-07", 2200);
                    salesTrends.Add("2026-03-08", 1900);
                    salesTrends.Add("2026-03-09", 2500);
                }
                if (topMovies.Count == 0)
                {
                    topMovies.Add("Inception", 120);
                    topMovies.Add("The Dark Knight", 95);
                    topMovies.Add("Interstellar", 80);
                    topMovies.Add("Avatar", 75);
                    topMovies.Add("Dune", 60);
                }
            }

            JavaScriptSerializer serializer = new JavaScriptSerializer();
            GenreDataJson = serializer.Serialize(genres);
            TicketStatusDataJson = serializer.Serialize(ticketStatus);
            SalesTrendDataJson = serializer.Serialize(salesTrends);
            TopMoviesDataJson = serializer.Serialize(topMovies);
        }
    }
}
