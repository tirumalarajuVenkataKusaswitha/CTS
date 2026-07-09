class Product:
    def __init__(self, product_id, product_name, category):
        self.product_id = product_id
        self.product_name = product_name
        self.category = category

    def __str__(self):
        return f"ID: {self.product_id}, Name: {self.product_name}, Category: {self.category}"


# ---------------- Linear Search ----------------

def linear_search(products, target_id):
    for product in products:
        if product.product_id == target_id:
            return product
    return None


# ---------------- Binary Search ----------------

def binary_search(products, target_id):
    low = 0
    high = len(products) - 1

    while low <= high:
        mid = (low + high) // 2

        if products[mid].product_id == target_id:
            return products[mid]

        elif products[mid].product_id < target_id:
            low = mid + 1

        else:
            high = mid - 1

    return None


# ---------------- Driver Code ----------------

products = [
    Product(101, "Laptop", "Electronics"),
    Product(102, "Keyboard", "Accessories"),
    Product(103, "Mouse", "Accessories"),
    Product(104, "Smartphone", "Electronics"),
    Product(105, "Headphones", "Audio")
]

# List for Binary Search (sorted by Product ID)
sorted_products = sorted(products, key=lambda p: p.product_id)

search_id = 104

print("Linear Search Result:")
result = linear_search(products, search_id)

if result:
    print(result)
else:
    print("Product not found.")

print("\nBinary Search Result:")
result = binary_search(sorted_products, search_id)

if result:
    print(result)
else:
    print("Product not found.")