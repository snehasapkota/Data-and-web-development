using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Dwad
{
    public partial class user : System.Web.UI.Page
    {
        protected global::System.Web.UI.HtmlControls.HtmlGenericControl insertPanel;

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        public void btnShowInsert_Click(object sender, EventArgs e)
        {
            insertPanel.Visible = true;
        }

        public void btnCloseInsert_Click(object sender, EventArgs e)
        {
            insertPanel.Visible = false;
        }

        protected void FormView1_PageIndexChanging(object sender, FormViewPageEventArgs e)
        {
        }
    }
}