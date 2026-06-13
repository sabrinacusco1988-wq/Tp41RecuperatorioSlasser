<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MovimientosCreate.aspx.cs" Inherits="Tp41RecuperatorioSlasser.MovimientosCreate" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Alta de Movimientos</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <div>

            <h2>Alta de Movimientos Contables</h2>

            Fecha:
            <asp:TextBox ID="txtFecha" runat="server" TextMode="Date"></asp:TextBox>

            <br /><br />

            Monto:
            <asp:TextBox ID="txtMonto" runat="server"></asp:TextBox>

            <br /><br />

            Tipo:
            <asp:DropDownList ID="ddlTipo" runat="server">
                <asp:ListItem Text="Debe" Value="D"></asp:ListItem>
                <asp:ListItem Text="Haber" Value="H"></asp:ListItem>
            </asp:DropDownList>

            <br /><br />

            Cuenta:
            <asp:DropDownList ID="ddlCuenta" runat="server"></asp:DropDownList>

            <br /><br />

            <asp:Button ID="btnGuardar"
                runat="server"
                Text="Guardar"
                OnClick="btnGuardar_Click" />

            <br /><br />

            <asp:Label ID="lblMensaje" runat="server"></asp:Label>
        </div>
    </form>
</body>
</html>
