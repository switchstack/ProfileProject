using Microsoft.AspNetCore.Mvc;

namespace ProfileProject.Web.Areas.Institutions.Controllers;

[Area("Institutions")]
public class HomeController : Controller
{
    public IActionResult Index()
    {
        return View();
    }
}
