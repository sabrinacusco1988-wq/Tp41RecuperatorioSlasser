using System;
using System.Configuration;
using System.Data.SqlClient;

namespace Tp41RecuperatorioSlasser
{
    public partial class CuentasCreate : System.Web.UI.Page
    {
        string conexion = ConfigurationManager.ConnectionStrings["conexion"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            if (txtDescripcion.Text == "")
            {
                lblMensaje.ForeColor = System.Drawing.Color.Red; 
                lblMensaje.Text = "Debe ingresar una descripción.";
                return;
            }

            using (SqlConnection cn = new SqlConnection(conexion))
            {
                string consulta = "INSERT INTO Cuentas (descripcion) VALUES (@descripcion)";

                SqlCommand cmd = new SqlCommand(consulta, cn);

                cmd.Parameters.AddWithValue("@descripcion", txtDescripcion.Text);

                cn.Open();
                cmd.ExecuteNonQuery();
            }

            lblMensaje.ForeColor = System.Drawing.Color.Green;
            lblMensaje.Text = "Cuenta guardada correctamente.";

            txtDescripcion.Text = "";
        }
    }
}