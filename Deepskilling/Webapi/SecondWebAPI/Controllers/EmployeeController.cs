using Microsoft.AspNetCore.Mvc;

namespace SecondWebAPI.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class EmployeeController : ControllerBase
    {
        static List<Employee> employees = new List<Employee>()
        {
            new Employee { Id = 1, Name = "John", Department = "IT" },
            new Employee { Id = 2, Name = "Alice", Department = "HR" }
        };

        [HttpGet]
        public IActionResult Get()
        {
            return Ok(employees);
        }

        [HttpPost]
        public IActionResult Post(Employee emp)
        {
            employees.Add(emp);
            return Ok(employees);
        }

        [HttpPut]
        public IActionResult Put(Employee emp)
        {
            var employee = employees.FirstOrDefault(x => x.Id == emp.Id);

            if (employee == null)
                return NotFound();

            employee.Name = emp.Name;
            employee.Department = emp.Department;

            return Ok(employee);
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            var employee = employees.FirstOrDefault(x => x.Id == id);

            if (employee == null)
                return NotFound();

            employees.Remove(employee);

            return Ok(employees);
        }
    }

    public class Employee
    {
        public int Id { get; set; }

        public string Name { get; set; }

        public string Department { get; set; }
    }
}