using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace HotelManagementProject
{
    public partial class UserDetails : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Username"] == null)
            {
                Response.Redirect("Login.aspx");
            }
            lblWelcome.Text = Session["Username"].ToString();

            if (!IsPostBack)
            {
                BindUsersGrid();
            }
        }

        private void BindUsersGrid()
        {
            string cs = ConfigurationManager.ConnectionStrings["HotelDB"].ConnectionString;
            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Users", con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvUsers.DataSource = dt;
                gvUsers.DataBind();
            }
        }

        protected void btnHotelRegistration_Click(object sender, EventArgs e)
        {
            Response.Redirect("HotelRegistration.aspx");
        }
    }
}
