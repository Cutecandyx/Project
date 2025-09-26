using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Project.Page
{
    public partial class navigation : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void lnkDashboard_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Page/dashboard.aspx");
        }

        protected void lnkEmployees_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Page/Employee.aspx");
        }

        protected void lnkEncounter_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Page/encounter.aspx");
        }

        protected void lnkReports_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Page/report.aspx");
        }

        protected void lnkLogout_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Page/login.aspx");
        }
    }
}