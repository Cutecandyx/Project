using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.Configuration;
using System.Web.Security;

namespace Project.Page
{
    public partial class login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void login_btn_Click(object sender, EventArgs e)
        {
            if (FormsAuthentication.Authenticate(txt_user.Text, txt_password.Text))
            {
                FormsAuthentication.RedirectFromLoginPage(txt_user.Text, true);
                Response.Redirect("dashboard.aspx");
            }
            else
            {
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Invalid username or password!');", true);

            }
        }
    }
}