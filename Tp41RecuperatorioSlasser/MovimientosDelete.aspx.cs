using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace Tp41RecuperatorioSlasser
{
    public partial class MovimientosDelete : System.Web.UI.Page
    {
        string conexion = ConfigurationManager.ConnectionStrings["conexion"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CargarMovimientos();
            }
        }

        private void CargarMovimientos()
        {
            SqlConnection cn = new SqlConnection(conexion);

            string consulta = @"SELECT 
                                    MovimientosContables.id,
                                    MovimientosContables.fecha,
                                    Cuentas.descripcion,
                                    MovimientosContables.tipo,
                                    MovimientosContables.monto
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
                txtFecha.Text = gvMovimientos.Rows[fila].Cells[1].Text;
                txtCuenta.Text = gvMovimientos.Rows[fila].Cells[2].Text;
                txtTipo.Text = gvMovimientos.Rows[fila].Cells[3].Text;
                txtMonto.Text = gvMovimientos.Rows[fila].Cells[4].Text;
            }
        }

        protected void btnEliminar_Click(object sender, EventArgs e)
        {
            if (txtId.Text == "")
            {
                lblMensaje.ForeColor = System.Drawing.Color.Red;
                lblMensaje.Text = "Debe seleccionar un movimiento.";
                return;
            }

            SqlConnection cn = new SqlConnection(conexion);

            string consulta = "DELETE FROM MovimientosContables WHERE id = @id";

            SqlCommand cmd = new SqlCommand(consulta, cn);

            cmd.Parameters.AddWithValue("@id", txtId.Text);

            cn.Open();

            cmd.ExecuteNonQuery();

            cn.Close();

            lblMensaje.ForeColor = System.Drawing.Color.Green;
            lblMensaje.Text = "Movimiento eliminado correctamente.";

            txtId.Text = "";
            txtFecha.Text = "";
            txtCuenta.Text = "";
            txtTipo.Text = "";
            txtMonto.Text = "";

            CargarMovimientos();
        }
    

    }
}