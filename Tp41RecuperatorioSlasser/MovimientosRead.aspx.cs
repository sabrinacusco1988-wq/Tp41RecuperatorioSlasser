using System;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;

namespace Tp41RecuperatorioSlasser
{
    public partial class MovimientosRead : System.Web.UI.Page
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

        protected void btnGenerarCSV_Click(object sender, EventArgs e)
        {
            StreamWriter arch = new StreamWriter(this.Server.MapPath(".") + "/MovimientosContables.csv");

            arch.WriteLine("Fecha;Descripcion;Tipo Operacion;Monto");

            SqlConnection cn = new SqlConnection(conexion);

            string consulta = @"SELECT
                                    MovimientosContables.fecha,
                                    Cuentas.descripcion,
                                    MovimientosContables.tipo,
                                    MovimientosContables.monto
                                FROM MovimientosContables, Cuentas
                                WHERE MovimientosContables.idCuenta = Cuentas.id";

            SqlCommand cmd = new SqlCommand(consulta, cn);

            cn.Open();

            SqlDataReader lector = cmd.ExecuteReader();

            while (lector.Read())
            {
                arch.WriteLine(
                    Convert.ToDateTime(lector["fecha"]).ToString("dd/MM/yyyy") + ";" +
                    lector["descripcion"].ToString() + ";" +
                    lector["tipo"].ToString() + ";" +
                    lector["monto"].ToString()
                );
            }

            lector.Close();

            cn.Close();

            arch.Close();

            lblMensaje.ForeColor = System.Drawing.Color.Blue;
            lblMensaje.Text = "Archivo CSV generado correctamente.";
        }
    

    }
}