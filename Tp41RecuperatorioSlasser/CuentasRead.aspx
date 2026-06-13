<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CuentasRead.aspx.cs" Inherits="Tp41RecuperatorioSlasser.CuentasRead" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Listado de Cuentas</title>

    <style>
    body {
        font-family: Arial;
        background-color: #f4f4f4;
        padding-top: 40px;
    }

    .contenedor {
        width: 700px;
        margin: auto;
        background-color: white;
        padding: 25px;
        border-radius: 10px;
        box-shadow: 0px 0px 10px #ccc;
    }

    h2 {
        color: #333;
        margin-top: 0;
    }

    .grilla {
        width: 100%;
        margin-top: 15px;
    }

    .grilla th {
        background-color: #007bff;
        color: white;
        padding: 10px;
    }

    .grilla td {
        padding: 8px;
        border-bottom: 1px solid #ddd;
    }

    .volver {
        display: inline-block;
        margin-top: 20px;
        text-decoration: none;
        color: #007bff;
        font-weight: bold;
    }

    .volver:hover {
        text-decoration: underline;
    }
</style>

</head>
<body>
    <form id="form1" runat="server">
        <div class="contenedor">
            <h2>Listado de Cuentas</h2>

            <asp:GridView ID="gvCuentas"
                runat="server"
                 CssClass="grilla"
                AutoGenerateColumns="False">

                <HeaderStyle HorizontalAlign="Center" />
                <RowStyle HorizontalAlign="Center" />

                <Columns>
                    <asp:BoundField DataField="id" HeaderText="ID" />
                    <asp:BoundField DataField="descripcion" HeaderText="Descripción" />
                </Columns>

            </asp:GridView>

             <br /><br />

             <a href="Menu Principal.aspx">← Volver al Menú Principal</a>

        </div>
    </form>
</body>
</html>
