using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace Tp41RecuperatorioSlasser
{
    public partial class CuentasDelete : System.Web.UI.Page
    {
        string conexion = ConfigurationManager.ConnectionStrings["conexion"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CargarCuentas();
            }

        }

        private void CargarCuentas()
        {
            using (SqlConnection cn = new SqlConnection(conexion))
            {
                string consulta = "SELECT id, descripcion FROM Cuentas";

                SqlCommand cmd = new SqlCommand(consulta, cn);

                cn.Open();

                SqlDataReader lector = cmd.ExecuteReader();

                gvCuentas.DataSource = lector;
                gvCuentas.DataBind();

                lector.Close();
            }
        }

        protected void gvCuentas_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Seleccionar")
            {
                int fila = Convert.ToInt32(e.CommandArgument);

                txtId.Text = gvCuentas.Rows[fila].Cells[0].Text;
                txtDescripcion.Text = gvCuentas.Rows[fila].Cells[1].Text;
            }
        }

        protected void btnEliminar_Click(object sender, EventArgs e)
        {
            if (txtId.Text == "")
            {
                lblMensaje.ForeColor = System.Drawing.Color.Red;
                lblMensaje.Text = "Debe seleccionar una cuenta.";
                return;
            }

            using (SqlConnection cn = new SqlConnection(conexion))
            {
                string consulta = "DELETE FROM Cuentas WHERE id = @id";

                SqlCommand cmd = new SqlCommand(consulta, cn);

                cmd.Parameters.AddWithValue("@id", txtId.Text);

                cn.Open();

                cmd.ExecuteNonQuery();
            }

            lblMensaje.ForeColor = System.Drawing.Color.Green;
            lblMensaje.Text = "Cuenta eliminada correctamente.";

            txtId.Text = "";
            txtDescripcion.Text = "";

            CargarCuentas();
        }

    }
}