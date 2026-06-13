using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace Tp41RecuperatorioSlasser
{
    public partial class MovimientosUpdate : System.Web.UI.Page
    {
        string conexion = ConfigurationManager.ConnectionStrings["conexion"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CargarCuentas();
                CargarMovimientos();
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

        private void CargarMovimientos()
        {
            SqlConnection cn = new SqlConnection(conexion);

            string consulta = @"SELECT 
                                    MovimientosContables.id,
                                    MovimientosContables.fecha,
                                    MovimientosContables.monto,
                                    MovimientosContables.tipo,
                                    MovimientosContables.idCuenta,
                                    Cuentas.descripcion
                                FROM MovimientosContables, Cuentas
                                WHERE MovimientosContables.idCuenta = Cuentas.id";

            SqlCommand cmd = new SqlCommand(consulta, cn);

            cn.Open();

            SqlDataReader lector = cmd.ExecuteReader();

            gvMovimientos.DataSource = lector;
            gvMovimientos.DataBind();

            lector.Close();
            cn.Close();
        }

        protected void gvMovimientos_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Seleccionar")
            {
                int fila = Convert.ToInt32(e.CommandArgument);

                txtId.Text = gvMovimientos.Rows[fila].Cells[0].Text;
                txtFecha.Text = Convert.ToDateTime(gvMovimientos.Rows[fila].Cells[1].Text).ToString("yyyy-MM-dd");
                txtMonto.Text = gvMovimientos.Rows[fila].Cells[2].Text;
                ddlTipo.SelectedValue = gvMovimientos.Rows[fila].Cells[3].Text;
                ddlCuenta.SelectedValue = gvMovimientos.Rows[fila].Cells[4].Text;
            }
        }

        protected void btnModificar_Click(object sender, EventArgs e)
        {
            if (txtId.Text == "")
            {
                lblMensaje.ForeColor = System.Drawing.Color.Red;
                lblMensaje.Text = "Debe seleccionar un movimiento.";
                return;
            }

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

            string consulta = @"UPDATE MovimientosContables
                                SET fecha = @fecha,
                                    monto = @monto,
                                    tipo = @tipo,
                                    idCuenta = @idCuenta
                                WHERE id = @id";

            SqlCommand cmd = new SqlCommand(consulta, cn);

            cmd.Parameters.AddWithValue("@fecha", txtFecha.Text);
            cmd.Parameters.AddWithValue("@monto", txtMonto.Text);
            cmd.Parameters.AddWithValue("@tipo", ddlTipo.SelectedValue);
            cmd.Parameters.AddWithValue("@idCuenta", ddlCuenta.SelectedValue);
            cmd.Parameters.AddWithValue("@id", txtId.Text);

            cn.Open();

            cmd.ExecuteNonQuery();

            cn.Close();

            lblMensaje.ForeColor = System.Drawing.Color.Green;
            lblMensaje.Text = "Movimiento modificado correctamente.";

            txtId.Text = "";
            txtFecha.Text = "";
            txtMonto.Text = "";

            CargarMovimientos();
        }

    }
}