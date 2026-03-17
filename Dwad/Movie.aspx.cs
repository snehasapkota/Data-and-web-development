using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Dwad
{
    public partial class Movie : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        public void btnShowInsert_Click(object sender, EventArgs e)
        {
            lblError.Visible = false;
            insertPanel.Visible = true;
        }

        public void btnCloseInsert_Click(object sender, EventArgs e)
        {
            insertPanel.Visible = false;
        }

        public void SqlDataSource1_Inserted(object sender, SqlDataSourceStatusEventArgs e)
        {
            if (e.Exception != null)
            {
                e.ExceptionHandled = true;
                lblError.Visible = true;
                
                if (e.Exception.Message.Contains("ORA-00001"))
                {
                    lblError.Text = "<strong>Error:</strong> Movie ID already exists. Please enter a unique ID.";
                }
                else
                {
                    lblError.Text = "<strong>Error:</strong> " + e.Exception.Message;
                }
                insertPanel.Visible = true;
            }
            else
            {
                lblError.Visible = false;
                insertPanel.Visible = false;
            }
        }

        public void SqlDataSource1_Updated(object sender, SqlDataSourceStatusEventArgs e)
        {
            if (e.Exception != null)
            {
                e.ExceptionHandled = true;
                // For updates, we might want to show error differently, but for now using the same label
                lblError.Visible = true;
                lblError.Text = "<strong>Update Error:</strong> " + e.Exception.Message;
            }
        }
    }
}