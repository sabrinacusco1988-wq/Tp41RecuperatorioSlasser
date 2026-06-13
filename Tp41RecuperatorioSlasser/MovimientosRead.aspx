<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MovimientosRead.aspx.cs" Inherits="Tp41RecuperatorioSlasser.MovimientosRead" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Listado de Movimientos</title>
    <style>
    body {
        font-family: Arial;
        background-color: #f4f4f4;
        padding-top: 40px;
    }

    .contenedor {
        width: 950px;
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
        text-align: center;
    }

    .grilla td {
        padding: 8px;
        text-align: center;
        border-bottom: 1px solid #ddd;
    }

    .botonCSV {
        background-color: #28a745;
        color: white;
        border: none;
        padding: 10px 20px;
        border-radius: 5px;
        font-weight: bold;
        cursor: pointer;
    }

    .botonCSV:hover {
        background-color: #218838;
    }

    .volver {
        display: inline-block;
        margin-top: 15px;
        text-decoration: none;
        color: #007bff;
        font-weight: bold;
    }

    .volver:hover {
        text-decoration: underline;
    }

    .mensaje {
        display: block;
        margin-top: 15px;
        font-weight: bold;
    }
</style>
</head>
<body>
    <form id="form1" runat="server">
         <div class="contenedor">

        <h2>Listado de Movimientos Contables</h2>

        <asp:GridView ID="gvMovimientos"
            runat="server"
            CssClass="grilla"
            AutoGenerateColumns="False">

            <HeaderStyle HorizontalAlign="Center" />
            <RowStyle HorizontalAlign="Center" />

            <Columns>
                <asp:BoundField DataField="id" HeaderText="ID" />
                <asp:BoundField DataField="fecha" HeaderText="Fecha" DataFormatString="{0:yyyy-MM-dd}" />
                <asp:BoundField DataField="descripcion" HeaderText="Cuenta" />
                <asp:BoundField DataField="tipo" HeaderText="Tipo" />
                <asp:BoundField DataField="monto" HeaderText="Monto" />
            </Columns>

        </asp:GridView>

        <br /><br />

        <asp:Button ID="btnGenerarCSV"
            runat="server"
            Text="📄 Generar CSV"
            CssClass="botonCSV"
            OnClick="btnGenerarCSV_Click" />

        <div style="margin-top:15px;">
            <asp:Label ID="lblMensaje"
                runat="server"
                CssClass="mensaje">
            </asp:Label>
        </div>

        <div style="margin-top:15px;">
            <a class="volver" href="Menu Principal.aspx">
                ← Volver al Menú Principal
            </a>
        </div>

    </div>
    </form>
</body>
</html>
