using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace JwtAuthenticationAPI.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class WeatherController : ControllerBase
    {
        [Authorize]
        [HttpGet]
        public IActionResult GetWeather()
        {
            return Ok(new
            {
                Message = "Welcome! You are authenticated.",
                Temperature = "30°C",
                City = "Hyderabad"
            });
        }
    }
}