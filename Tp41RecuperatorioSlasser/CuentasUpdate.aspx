<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CuentasUpdate.aspx.cs" Inherits="Tp41RecuperatorioSlasser.CuentasUpdate" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Modificar Cuenta</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
             <h2>Modificar Cuenta</h2>

            ID:
            <asp:TextBox ID="txtId"
                runat="server"
                ReadOnly="true">
            </asp:TextBox>

            <br /><br />

            Descripción:
            <asp:TextBox ID="txtDescripcion"
                runat="server">
            </asp:TextBox>

            <br /><br />

            <asp:Button ID="btnModificar"
                runat="server"
                Text="Modificar"
                OnClick="btnModificar_Click" />

            <br /><br />

            <asp:Label ID="lblMensaje"
                runat="server">
            </asp:Label>

            <br /><br />

            <asp:GridView ID="gvCuentas"
                runat="server"
                AutoGenerateColumns="False"
                OnRowCommand="gvCuentas_RowCommand">

                <HeaderStyle HorizontalAlign="Center" />
                <RowStyle HorizontalAlign="Center" />

                <Columns>
                    <asp:BoundField DataField="id" HeaderText="ID" />
                    <asp:BoundField DataField="descripcion" HeaderText="Descripción" />

                    <asp:ButtonField
                        ButtonType="Button"
                        CommandName="Seleccionar"
                        Text="Seleccionar" />
                </Columns>

            </asp:GridView>
        </div>
    </form>
</body>
</html>
