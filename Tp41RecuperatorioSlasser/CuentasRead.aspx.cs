using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;


namespace Tp41RecuperatorioSlasser
{
    public partial class CuentasRead : System.Web.UI.Page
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
    }
}