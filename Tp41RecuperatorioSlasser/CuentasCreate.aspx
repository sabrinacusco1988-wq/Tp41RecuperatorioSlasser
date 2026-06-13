<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CuentasCreate.aspx.cs" Inherits="Tp41RecuperatorioSlasser.CuentasCreate" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Alta de Cuentas</title>
    <style>
    body {
        font-family: Arial;
        background-color: #f4f4f4;
        padding-top: 50px;
    }

    .contenedor {
        width: 400px;
        margin: auto;
        background-color: white;
        padding: 25px;
        border-radius: 10px;
        box-shadow: 0px 0px 10px #ccc;
    }

    h2 {
        text-align: left;
        color: #333;
        margin-top: 0;
    }

    .texto {
        width: 95%;
        padding: 8px;
    }

    .boton {
        background-color: #007bff;
        color: white;
        border: none;
        padding: 10px 20px;
        border-radius: 5px;
        cursor: pointer;
    }

    .boton:hover {
        background-color: #0056b3;
    }

    .volver {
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
            <h2>Alta de Cuentas</h2>

            <asp:Label ID="lblDescripcion" runat="server" Text="Descripción:"></asp:Label>
            <br />

            <asp:TextBox ID="txtDescripcion" runat="server"></asp:TextBox>

            <br /><br />

            <asp:Button ID="btnGuardar"
                runat="server"
                Text="Guardar"
                CssClass="boton"
                OnClick="btnGuardar_Click" />

            <div style="margin-top:15px;">
            <asp:Label ID="lblMensaje" runat="server" CssClass="mensaje"></asp:Label>
            </div>

            <br /><br />

            <div style="margin-top:15px;">
            <a class="volver" href="Menu Principal.aspx"> ← Volver al Menú Principal</a>

         
        </div>
      </div>
    </form>
</body>
</html>
