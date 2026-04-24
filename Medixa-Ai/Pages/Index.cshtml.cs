using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.RazorPages;

namespace Medixa_Ai.Pages
{
    public class IndexModel : PageModel
    {
        public void OnGet()
        {
            // Redirect to the main dashboard
            Response.Redirect("/StuffDashboard");
        }
    }
}
