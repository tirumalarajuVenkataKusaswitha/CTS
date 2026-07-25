using Microsoft.EntityFrameworkCore;
using RetailInventory.Data;

namespace RetailInventory
{
    internal class Program
    {
        static async Task Main(string[] args)
        {
            using var context = new AppDbContext();

            // Retrieve All Products
            Console.WriteLine("All Products");

            var products = await context.Products.ToListAsync();

            foreach (var p in products)
            {
                Console.WriteLine($"{p.Name} - ₹{p.Price}");
            }

            Console.WriteLine();

            // Find Product by Primary Key
            var product = await context.Products.FindAsync(1);

            Console.WriteLine($"Found Product: {product?.Name}");

            Console.WriteLine();

            // Retrieve First Expensive Product
            var expensive = await context.Products
                .FirstOrDefaultAsync(p => p.Price > 50000);

            Console.WriteLine($"Expensive Product: {expensive?.Name}");
        }
    }
}