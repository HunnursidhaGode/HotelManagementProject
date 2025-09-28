using System;
using System.Data.SqlClient;
using System.Configuration;

namespace HotelManagementProject
{
    public partial class UserRegistration : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e) { }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            if (txtPassword.Text != txtConfirmPassword.Text)
            {
                lblMsg.Text = "Passwords do not match";
                return;
            }

            string gender = rdoMale.Checked ? "Male" : "Female";
            string languages = "";
            if (chkEnglish.Checked) languages += "English,";
            if (chkTelugu.Checked) languages += "Telugu,";
            if (chkHindi.Checked) languages += "Hindi,";
            if (languages.EndsWith(",")) languages = languages.Substring(0, languages.Length - 1);

            string cs = ConfigurationManager.ConnectionStrings["HotelDB"].ConnectionString;
            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlCommand cmd = new SqlCommand(
                    "INSERT INTO Users (FirstName, LastName, Username, Gender, Password, Email, Phone, Address, Age, Languages, Country) " +
                    "VALUES (@FirstName,@LastName,@Username,@Gender,@Password,@Email,@Phone,@Address,@Age,@Languages,@Country)", con);
                cmd.Parameters.AddWithValue("@FirstName", txtFirstName.Text);
                cmd.Parameters.AddWithValue("@LastName", txtLastName.Text);
                cmd.Parameters.AddWithValue("@Username", txtUsername.Text);
                cmd.Parameters.AddWithValue("@Gender", gender);
                cmd.Parameters.AddWithValue("@Password", txtPassword.Text);
                cmd.Parameters.AddWithValue("@Email", txtEmail.Text);
                cmd.Parameters.AddWithValue("@Phone", txtPhone.Text);
                cmd.Parameters.AddWithValue("@Address", txtAddress.Text);
                cmd.Parameters.AddWithValue("@Age", txtAge.Text);
                cmd.Parameters.AddWithValue("@Languages", languages);
                cmd.Parameters.AddWithValue("@Country", ddlCountry.SelectedValue);

                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();

                Response.Redirect("RegistrationSuccess.aspx");
            }
        }
    }
}
