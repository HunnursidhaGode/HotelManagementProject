using System;
using System.Data.SqlClient;
using System.Configuration;

namespace HotelManagementProject
{
    public partial class HotelRegistration : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Username"] == null)
            {
                Response.Redirect("Login.aspx");
            }
            txtUsername.Text = Session["Username"].ToString();
        }

        protected void btnRegisterHotel_Click(object sender, EventArgs e)
        {
            string roomType = rdoDeluxe.Checked ? "Deluxe" : "Ordinary";
            string amenities = "";
            if (chkAC.Checked) amenities += "AC,";
            if (chkComputer.Checked) amenities += "Computer,";
            if (amenities.EndsWith(",")) amenities = amenities.Substring(0, amenities.Length - 1);

            string cs = ConfigurationManager.ConnectionStrings["HotelDB"].ConnectionString;
            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlCommand cmd = new SqlCommand(
                    "INSERT INTO Hotels (Username, RoomType, Amenities) VALUES (@Username,@RoomType,@Amenities)", con);
                cmd.Parameters.AddWithValue("@Username", txtUsername.Text);
                cmd.Parameters.AddWithValue("@RoomType", roomType);
                cmd.Parameters.AddWithValue("@Amenities", amenities);

                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();

                lblMsg.Text = "Hotel Registered Successfully!";
                Response.Redirect("HotelDetails.aspx");
            }
        }
    }
}
