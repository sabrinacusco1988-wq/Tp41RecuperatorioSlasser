<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MovimientosCreate.aspx.cs" Inherits="Tp41RecuperatorioSlasser.MovimientosCreate" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Alta de Movimientos</title>
    <style>
    body {
        font-family: Arial;
        background-color: #f4f4f4;
        padding-top: 40px;
    }

    .contenedor {
        width: 500px;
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

    .campo {
        width: 250px;
        padding: 8px;
    }

    .botonGuardar {
        background-color: #007bff;
        color: white;
        border: none;
        padding: 10px 20px;
        border-radius: 5px;
        cursor: pointer;
    }

    .botonGuardar:hover {
        background-color: #0056b3;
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

    .etiqueta {
        font-weight: bold;
        color: #444;
    }
</style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="contenedor">

            <h2>Alta de Movimientos Contables</h2>

            <span class="etiqueta">Fecha:</span>
            <br />
            <asp:TextBox ID="txtFecha" runat="server" TextMode="Date"  CssClass="campo"></asp:TextBox>

            <br /><br />

            <span class="etiqueta">Monto:</span>
            <br />
            <asp:TextBox ID="txtMonto" runat="server"  CssClass="campo"></asp:TextBox>

            <br /><br />

            <span class="etiqueta">Tipo:</span>
            <br />
            <asp:DropDownList ID="ddlTipo" runat="server" CssClass="campo">
                <asp:ListItem Text="Debe" Value="D"></asp:ListItem>
                <asp:ListItem Text="Haber" Value="H"></asp:ListItem>
            </asp:DropDownList>

            <br /><br />

            <span class="etiqueta">Cuenta:</span>
            <br />
            <asp:DropDownList ID="ddlCuenta" runat="server"  CssClass="campo"></asp:DropDownList>

            <br /><br />

            <asp:Button ID="btnGuardar"
                runat="server"
                Text="Guardar"
                CssClass="botonGuardar"
                OnClick="btnGuardar_Click" />

            <br /><br />

            <div style="margin-top:15px;">
            <asp:Label ID="lblMensaje" runat="server"></asp:Label>
            </div>

            <br /><br />

            <div style="margin-top:15px;">
            <a class="volver" href="Menu Principal.aspx">← Volver al Menú Principal</a>
        </div>
      </div>
    </form>
</body>
</html>
