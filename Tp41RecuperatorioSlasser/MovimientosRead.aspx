<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MovimientosRead.aspx.cs" Inherits="Tp41RecuperatorioSlasser.MovimientosRead" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Listado de Movimientos</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
             <h2>Listado de Movimientos Contables</h2>

            <asp:GridView ID="gvMovimientos"
                runat="server"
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
                Text="Generar CSV"
                OnClick="btnGenerarCSV_Click"
                BackColor="DodgerBlue"
                ForeColor="White"
                Font-Bold="true"
                Height="35px"
                Width="120px"/>

            <br /><br />

            <asp:Label ID="lblMensaje" runat="server"></asp:Label>
        </div>
    </form>
</body>
</html>
