using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace HotelManagementProject
{
    public partial class HotelDetails : System.Web.UI.Page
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
                BindHotelsGrid();
            }
        }

        private void BindHotelsGrid()
        {
            string cs = ConfigurationManager.ConnectionStrings["HotelDB"].ConnectionString;
            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Hotels WHERE Username=@Username", con);
                da.SelectCommand.Parameters.AddWithValue("@Username", Session["Username"].ToString());
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvHotels.DataSource = dt;
                gvHotels.DataBind();
            }
        }
    }
}
