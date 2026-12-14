using System;
using System.Web;

namespace Tribunal_Electronico
{
    public class Global : HttpApplication
    {
        protected void Application_Error(object sender, EventArgs e)
        {
            Exception ex = Server.GetLastError();

            // Log del error
            System.Diagnostics.Debug.WriteLine($"Error: {ex.Message}");

            // Limpiar error
            Server.ClearError();

            // Redirigir a página de error
            Response.Redirect("~/Error.aspx");
        }
    }
}