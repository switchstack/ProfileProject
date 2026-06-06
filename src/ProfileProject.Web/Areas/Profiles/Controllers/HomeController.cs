using Microsoft.AspNetCore.Mvc;

namespace ProfileProject.Web.Areas.Profiles.Controllers;

[Area("Profiles")]
public class HomeController : Controller
{
    public IActionResult Index()
    {
        return View();
    }
}
