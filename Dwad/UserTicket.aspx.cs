using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Dwad
{
    public partial class UserTicket : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Set default date range only on first load
            if (!IsPostBack)
            {
                SetDefaultDates();
            }
        }

        private void SetDefaultDates()
        {
            txtFrom.Text = DateTime.Today.AddMonths(-6).ToString("yyyy-MM-dd");
            txtTo.Text   = DateTime.Today.ToString("yyyy-MM-dd");
        }

        public void ddlUser_SelectedIndexChanged(object sender, EventArgs e)
        {
            // Requirement: "automatically display all tickets purchased" when selecting a user
            if (ddlUser.SelectedValue != "ALL")
            {
                txtFrom.Text = "";
                txtTo.Text = "";
                divUserSummary.Visible = true;
            }
            else
            {
                divUserSummary.Visible = false;
            }
            GridView1.DataBind(); // Force fresh data load
        }

        public void txtFrom_TextChanged(object sender, EventArgs e)
        {
            // Requirement: When From Date is selected, To Date should automatically be set to 6 months later
            if (!string.IsNullOrEmpty(txtFrom.Text))
            {
                DateTime fromDate;
                if (DateTime.TryParse(txtFrom.Text, out fromDate))
                {
                    txtTo.Text = fromDate.AddMonths(6).ToString("yyyy-MM-dd");
                }
            }
        }

        public void btnClear_Click(object sender, EventArgs e)
        {
            // Requirement: Clear button resets dates and shows all tickets of the selected user again
            txtFrom.Text = "";
            txtTo.Text = "";
            divUserSummary.Visible = (ddlUser.SelectedValue != "ALL");
            // Keep current ddlUser selection
        }
    }
}