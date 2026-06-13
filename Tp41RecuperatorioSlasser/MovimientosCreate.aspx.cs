using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace Tp41RecuperatorioSlasser
{
    public partial class MovimientosCreate : System.Web.UI.Page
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
            SqlConnection cn = new SqlConnection(conexion);

            string consulta = "SELECT id, descripcion FROM Cuentas";

            SqlCommand cmd = new SqlCommand(consulta, cn);

            cn.Open();

            SqlDataReader lector = cmd.ExecuteReader();

            ddlCuenta.DataSource = lector;
            ddlCuenta.DataTextField = "descripcion";
            ddlCuenta.DataValueField = "id";
            ddlCuenta.DataBind();

            lector.Close();
            cn.Close();
        }

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            if (txtFecha.Text == "")
            {
                lblMensaje.ForeColor = System.Drawing.Color.Red;
                lblMensaje.Text = "Debe ingresar una fecha.";
                return;
            }

            if (txtMonto.Text == "")
            {
                lblMensaje.ForeColor = System.Drawing.Color.Red;
                lblMensaje.Text = "Debe ingresar un monto.";
                return;
            }

            SqlConnection cn = new SqlConnection(conexion);

            string consulta = @"INSERT INTO MovimientosContables
                                (fecha, monto, tipo, idCuenta)
                                VALUES
                                (@fecha, @monto, @tipo, @idCuenta)";

            SqlCommand cmd = new SqlCommand(consulta, cn);

            cmd.Parameters.AddWithValue("@fecha", txtFecha.Text);
            cmd.Parameters.AddWithValue("@monto", txtMonto.Text);
            cmd.Parameters.AddWithValue("@tipo", ddlTipo.SelectedValue);
            cmd.Parameters.AddWithValue("@idCuenta", ddlCuenta.SelectedValue);

            cn.Open();

            cmd.ExecuteNonQuery();

            cn.Close();

            lblMensaje.ForeColor = System.Drawing.Color.Green;
            lblMensaje.Text = "Movimiento guardado correctamente.";

            txtFecha.Text = "";
            txtMonto.Text = "";
        }
    

    }
}