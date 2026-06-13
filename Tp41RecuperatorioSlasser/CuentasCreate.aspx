<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CuentasCreate.aspx.cs" Inherits="Tp41RecuperatorioSlasser.CuentasCreate" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Alta de Cuentas</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h2>Alta de Cuentas</h2>

            <asp:Label ID="lblDescripcion" runat="server" Text="Descripción:"></asp:Label>
            <br />

            <asp:TextBox ID="txtDescripcion" runat="server"></asp:TextBox>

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
