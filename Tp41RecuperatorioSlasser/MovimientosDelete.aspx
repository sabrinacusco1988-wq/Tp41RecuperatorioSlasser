<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MovimientosDelete.aspx.cs" Inherits="Tp41RecuperatorioSlasser.MovimientosDelete" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Eliminar Movimiento</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
             <h2>Eliminar Movimiento Contable</h2>

            ID:
            <asp:TextBox ID="txtId" runat="server" ReadOnly="true"></asp:TextBox>

            <br /><br />

            Fecha:
            <asp:TextBox ID="txtFecha" runat="server" ReadOnly="true"></asp:TextBox>

            <br /><br />

            Cuenta:
            <asp:TextBox ID="txtCuenta" runat="server" ReadOnly="true"></asp:TextBox>

            <br /><br />

            Tipo:
            <asp:TextBox ID="txtTipo" runat="server" ReadOnly="true"></asp:TextBox>

            <br /><br />

            Monto:
            <asp:TextBox ID="txtMonto" runat="server" ReadOnly="true"></asp:TextBox>

            <br /><br />

            <asp:Button ID="btnEliminar"
                runat="server"
                Text="Eliminar"
                OnClick="btnEliminar_Click" />

            <br /><br />

            <asp:Label ID="lblMensaje" runat="server"></asp:Label>

            <br /><br />

            <asp:GridView ID="gvMovimientos"
                runat="server"
                AutoGenerateColumns="False"
                OnRowCommand="gvMovimientos_RowCommand">

                <Columns>
                    <asp:BoundField DataField="id" HeaderText="ID" />
                    <asp:BoundField DataField="fecha" HeaderText="Fecha" DataFormatString="{0:yyyy-MM-dd}" />
                    <asp:BoundField DataField="descripcion" HeaderText="Cuenta" />
                    <asp:BoundField DataField="tipo" HeaderText="Tipo" />
                    <asp:BoundField DataField="monto" HeaderText="Monto" />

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
