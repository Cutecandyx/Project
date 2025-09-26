using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Project.Page
{
    public partial class report : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            {
                // Example data binding
                lblTotalEmployees.Text = "150";
                lblHealthyEmployees.Text = "120";
                lblMonitoringEmployees.Text = "20";
                lblCriticalEmployees.Text = "10";
            }
        }
    }
}