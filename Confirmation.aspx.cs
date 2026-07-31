using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;

namespace Mthethwaa_45088756
{
    public partial class Confirmation : System.Web.UI.Page
    {
        SqlConnection conn;
        SqlCommand cmd;
        SqlDataAdapter adap;
        DataSet ds;
        string connStr = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\NWU_Sport.mdf;Integrated Security=True";
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {

            }
            catch (Exception error)
            {
                lblError2.Text = error.Message;
            }
            // Call the cookie
            HttpCookie userCookie = Request.Cookies["InfoCookie"];
            if (userCookie != null)
            {
                // Display the output
                lblNamesDisplay.Text = "Congratulations " + userCookie["name"] + " " + userCookie["surname"] + ", your registration was successful.";
                lblCodeDisplay.Text = "You have registered for " + userCookie["code"];
                
            }
            // Call the session
            if (Session["code"] != null)
            {
                lblDateDisplay.Text = "You will start your training on " + Session["Date"];
            }
            // Read from the datagrid
            using (conn = new SqlConnection(connStr))
            {
                adap = new SqlDataAdapter();
                ds = new DataSet();

                string sql = "SELECT * FROM Players";
                cmd = new SqlCommand(sql, conn);

                adap.SelectCommand = cmd;
                adap.Fill(ds);

                gvDetails.DataSource = ds;
                gvDetails.DataBind();
            }
        }

        protected void btnNewRegister_Click(object sender, EventArgs e)
        {
            Response.Redirect("Default.aspx");
        }

        
    }
}