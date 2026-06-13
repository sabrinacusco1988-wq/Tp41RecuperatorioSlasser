<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CuentasRead.aspx.cs" Inherits="Tp41RecuperatorioSlasser.CuentasRead" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Listado de Cuentas</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h2>Listado de Cuentas</h2>

            <asp:GridView ID="gvCuentas"
                runat="server"
                AutoGenerateColumns="False">

                <HeaderStyle HorizontalAlign="Center" />
                <RowStyle HorizontalAlign="Center" />

                <Columns>
                    <asp:BoundField DataField="id" HeaderText="ID" />
                    <asp:BoundField DataField="descripcion" HeaderText="Descripción" />
                </Columns>

            </asp:GridView>
        </div>
    </form>
</body>
</html>
