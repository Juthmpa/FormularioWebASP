using System;
using System.Data;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace FormularioWebASP
{
    public partial class Formulario : System.Web.UI.Page
    {
        // Variable estática para mantener los datos temporalmente
        private static DataTable tablaDatos;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Crear la estructura de la tabla al iniciar la página
                tablaDatos = new DataTable();
                tablaDatos.Columns.Add("Nombres");
                tablaDatos.Columns.Add("Apellidos");
                tablaDatos.Columns.Add("Edad");
                tablaDatos.Columns.Add("Email");
                gvDatos.DataSource = tablaDatos;
                gvDatos.DataBind();
            }
        }

        protected void btnAgregar_Click(object sender, EventArgs e)
        {
            // Validar que los campos no estén vacíos
            if (string.IsNullOrEmpty(txtNombres.Text) ||
                string.IsNullOrEmpty(txtApellidos.Text) ||
                string.IsNullOrEmpty(txtEdad.Text) ||
                string.IsNullOrEmpty(txtEmail.Text))
            {
                Response.Write("<script>alert('Por favor, complete todos los campos.');</script>");
                return;
            }

            // Agregar nueva fila a la tabla
            DataRow fila = tablaDatos.NewRow();
            fila["Nombres"] = txtNombres.Text;
            fila["Apellidos"] = txtApellidos.Text;
            fila["Edad"] = txtEdad.Text;
            fila["Email"] = txtEmail.Text;

            tablaDatos.Rows.Add(fila);

            // Mostrar en el GridView
            gvDatos.DataSource = tablaDatos;
            gvDatos.DataBind();

            // Limpiar los campos
            txtNombres.Text = "";
            txtApellidos.Text = "";
            txtEdad.Text = "";
            txtEmail.Text = "";
        }
    }
}