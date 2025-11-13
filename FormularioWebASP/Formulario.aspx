<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Formulario.aspx.cs" Inherits="FormularioWebASP.Formulario" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Formulario de Registro</title>
    <style>
        body { font-family: Arial; background-color: #f3f3f3; margin: 30px; }
        .container { background: white; border-radius: 10px; padding: 20px; width: 500px; box-shadow: 0 0 10px #ccc; }
        label { display: block; margin-top: 10px; font-weight: bold; }
        input[type=text], input[type=number], input[type=email] {
            width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 5px;
        }
        .btn { margin-top: 15px; background-color: #168E7F; color: white; border: none; padding: 10px 15px; border-radius: 5px; cursor: pointer; }
        .btn:hover { background-color: #0F5F54; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h2>Registro de Datos Personales</h2>

            <label>Nombres:</label>
            <asp:TextBox ID="txtNombres" runat="server"></asp:TextBox>

            <label>Apellidos:</label>
            <asp:TextBox ID="txtApellidos" runat="server"></asp:TextBox>

            <label>Edad:</label>
            <asp:TextBox ID="txtEdad" runat="server" TextMode="Number"></asp:TextBox>

            <label>Email:</label>
            <asp:TextBox ID="txtEmail" runat="server" TextMode="Email"></asp:TextBox>

            <asp:Button ID="btnAgregar" runat="server" CssClass="btn" Text="Agregar al listado" OnClick="btnAgregar_Click" />

            <hr />

            <asp:GridView ID="gvDatos" runat="server" AutoGenerateColumns="true" CssClass="table" BorderColor="#ccc"
                BorderWidth="1px" CellPadding="5" GridLines="Both">
            </asp:GridView>
        </div>
    </form>
</body>
</html>
