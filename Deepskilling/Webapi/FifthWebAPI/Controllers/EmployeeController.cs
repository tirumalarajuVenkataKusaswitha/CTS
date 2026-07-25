using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using FifthWebAPI.Models;

namespace FifthWebAPI.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    [Authorize]
    public class EmployeeController : ControllerBase
    {
        static List<Employee> employees = new()
        {
            new Employee
            {
                Id=1,
                Name="John",
                Department="IT",
                Salary=50000
            },

            new Employee
            {
                Id=2,
                Name="Alice",
                Department="HR",
                Salary=60000
            },

            new Employee
            {
                Id=3,
                Name="David",
                Department="Finance",
                Salary=70000
            }
        };

        [HttpGet]
        public IActionResult Get()
        {
            return Ok(employees);
        }

        [HttpPost]
        public IActionResult Post([FromBody] Employee employee)
        {
            employees.Add(employee);

            return Ok(employee);
        }

        [HttpPut]
        public IActionResult Put([FromBody] Employee employee)
        {
            var emp = employees.FirstOrDefault(e => e.Id == employee.Id);

            if (emp == null)
                return BadRequest("Invalid Employee Id");

            emp.Name = employee.Name;
            emp.Department = employee.Department;
            emp.Salary = employee.Salary;

            return Ok(emp);
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            var emp = employees.FirstOrDefault(e => e.Id == id);

            if (emp == null)
                return BadRequest("Invalid Employee Id");

            employees.Remove(emp);

            return Ok("Employee Deleted");
        }
    }
}