<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Menu Principal.aspx.cs" Inherits="Tp41RecuperatorioSlasser.Menu_Principal" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Menú Principal</title>
    <style>
        body {
            font-family: Arial;
            background-color: #f4f4f4;
            text-align: center;
            padding-top: 60px;
        }

        .contenedor {
            background-color: white;
            width: 400px;
            margin: auto;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0px 0px 10px #ccc;
        }

        h1 {
            color: #333;
        }

        .boton {
            display: block;
            background-color: #007bff;
            color: white;
            text-decoration: none;
            padding: 12px;
            margin: 15px;
            border-radius: 6px;
        }

        .boton:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="contenedor">
             <h1>Menú Principal</h1>

            <a class="boton" href="CuentasCreate.aspx">Alta de Cuentas</a>
            <a class="boton" href="CuentasRead.aspx">Listado de Cuentas</a>
            <a class="boton" href="CuentasUpdate.aspx">Modificar Cuentas</a>
            <a class="boton" href="CuentasDelete.aspx">Eliminar Cuentas</a>
            <a class="boton" href="MovimientosCreate.aspx">Alta de Movimientos</a>
            <a class="boton" href="MovimientosRead.aspx">Listado de Movimientos</a>
            <a class="boton" href="MovimientosUpdate.aspx">Modificar Movimientos</a>
            <a class="boton" href="MovimientosDelete.aspx">Eliminar Movimientos</a>
        </div>
    </form>
</body>
</html>
