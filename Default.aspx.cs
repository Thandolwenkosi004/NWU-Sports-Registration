using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace Mthethwaa_45088756
{
    public partial class Default : System.Web.UI.Page
    {
        // Declare the sqls
        SqlConnection conn;
        SqlCommand cmd;
        string connStr = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\NWU_Sport.mdf;Integrated Security=True";
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                calRegistration.SelectedDate = DateTime.Today.Date;
            }
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            // Use the exceptions
            try
            {
                // Use cookies to store  name, surname and sporting code
                HttpCookie user = new HttpCookie("InfoCookie");
                user["name"] = txtName.Text;
                user["surname"] = txtSurname.Text;
                user["code"] = ddlCode.SelectedItem.ToString();

                user.Expires = DateTime.Today.AddMinutes(15);
                Response.Cookies.Add(user);

                string myDate = calRegistration.SelectedDate.ToString("yyyy/MM/dd");
                // Use session to store date
                Session["Date"] = myDate;

                // INSERT
                using (conn = new SqlConnection(connStr))
                {
                    conn.Open();

                    string sqlInsert = "INSERT INTO Players(Name, Surname, StudentNo, Gender, SportingCode, StartDate) VALUES(@name, @surname, @studentno, @gender, @sportingcode, @startdate)";
                    cmd = new SqlCommand(sqlInsert, conn);

                    cmd.Parameters.AddWithValue("@name", user["name"]);
                    cmd.Parameters.AddWithValue("@surname", user["surname"]);
                    cmd.Parameters.AddWithValue("@studentno", txtStudentNo.Text);
                    cmd.Parameters.AddWithValue("@gender", rboGender.SelectedItem.ToString());
                    cmd.Parameters.AddWithValue("@sportingcode", user["code"]);
                    cmd.Parameters.AddWithValue("@startdate", Session["Date"]);

                    cmd.ExecuteNonQuery();

                }


                // Redirect to Confirmation.aspx
                Response.Redirect("Confirmation.aspx");
            }
            catch (Exception er)
            {
                lblError.Text = er.Message;
            }
            
        }
    }
}