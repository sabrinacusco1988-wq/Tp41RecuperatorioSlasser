<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MovimientosUpdate.aspx.cs" Inherits="Tp41RecuperatorioSlasser.MovimientosUpdate" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Modificar Movimiento</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            
            <h2>Modificar Movimiento Contable</h2>

            ID:
            <asp:TextBox ID="txtId" runat="server" ReadOnly="true"></asp:TextBox>

            <br /><br />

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

            <asp:Button ID="btnModificar"
                runat="server"
                Text="Modificar"
                OnClick="btnModificar_Click" />

            <br /><br />

            <asp:Label ID="lblMensaje" runat="server"></asp:Label>

            <br /><br />

            <asp:GridView ID="gvMovimientos"
                runat="server"
                AutoGenerateColumns="False"
                OnRowCommand="gvMovimientos_RowCommand">

                <HeaderStyle HorizontalAlign="Center" />
                <RowStyle HorizontalAlign="Center" />

                <Columns>
                    <asp:BoundField DataField="id" HeaderText="ID" />
                    <asp:BoundField DataField="fecha" HeaderText="Fecha" DataFormatString="{0:yyyy-MM-dd}" />
                    <asp:BoundField DataField="monto" HeaderText="Monto" />
                    <asp:BoundField DataField="tipo" HeaderText="Tipo" />
                    <asp:BoundField DataField="idCuenta" HeaderText="Id Cuenta" />
                    <asp:BoundField DataField="descripcion" HeaderText="Cuenta" />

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
