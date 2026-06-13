<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MovimientosUpdate.aspx.cs" Inherits="Tp41RecuperatorioSlasser.MovimientosUpdate" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Modificar Movimiento</title>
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

    .campo {
        width: 250px;
        padding: 8px;
    }

    .etiqueta {
        font-weight: bold;
        color: #444;
    }

    .botonModificar {
        background-color: #28a745;
        color: white;
        border: none;
        padding: 10px 20px;
        border-radius: 5px;
        cursor: pointer;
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

    .volver {
        display: inline-block;
        margin-top: 20px;
        text-decoration: none;
        color: #007bff;
        font-weight: bold;
    }
</style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="contenedor">
            
            <h2>Modificar Movimiento Contable</h2>

            <span class="etiqueta">ID:</span><br />
            <asp:TextBox ID="txtId" runat="server" ReadOnly="true" CssClass="campo"></asp:TextBox>

            <br /><br />

           <span class="etiqueta"> Fecha:</span><br />
            <asp:TextBox ID="txtFecha" runat="server" TextMode="Date" CssClass="campo"></asp:TextBox>

            <br /><br />

           <span class="etiqueta"> Monto:</span><br />
            <asp:TextBox ID="txtMonto" runat="server" CssClass="campo"></asp:TextBox>

            <br /><br />

            <span class="etiqueta">Tipo:</span><br />
            <asp:DropDownList ID="ddlTipo" runat="server" CssClass="campo">
                <asp:ListItem Text="Debe" Value="D"></asp:ListItem>
                <asp:ListItem Text="Haber" Value="H"></asp:ListItem>
            </asp:DropDownList>

            <br /><br />

            <span class="etiqueta">Cuenta:</span><br />
            <asp:DropDownList ID="ddlCuenta" runat="server" CssClass="campo"></asp:DropDownList>

            <br /><br />

            <asp:Button ID="btnModificar"
                runat="server"
                Text="Modificar"
                CssClass="botonModificar"
                OnClick="btnModificar_Click" />

            <br /><br />

            <div style="margin-top:15px;">
            <asp:Label ID="lblMensaje" runat="server"></asp:Label>
            </div>

            <br /><br />

            <asp:GridView ID="gvMovimientos"
                runat="server"
                CssClass="grilla"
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

             <br /><br />

             <div style="margin-top:15px;">
            <a class="volver" href="Menu Principal.aspx">← Volver al Menú Principal</a>
        </div>
      </div>
    </form>
</body>
</html>
