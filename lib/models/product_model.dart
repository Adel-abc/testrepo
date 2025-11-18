

class Product
{
  final String name;
  final double price;
  final String description;
  final String id;
  final String imagePath;
  final String categoryName;
  final String stockQuantity;

  Product({required this.name, required this.price, required this.description, required this.id, required this.imagePath, required this.categoryName, required this.stockQuantity});

}




class ProductModel
{
  final List<Product> products;

  ProductModel({required this.products});

  factory ProductModel.fromJson({required List json})
  {
    final List<Product> temp = json.map<Product>(
            (pro){
          return Product(
            id: pro['id'] ?? "",
            name: pro['name'] ?? "",
            description: pro['description'] ?? "",
            stockQuantity: pro['stockQuantity'] ?? "",
            price: pro['price'] ?? "",
            categoryName: pro['category']['name'] ?? "", // error => The argument type 'String' can't be assigned to the parameter type 'int'. (Documentation)
            imagePath: pro['imagePath'] ?? ""
          );
        }
    ).toList();
    return ProductModel(products: temp); //MostafaRadian
  }

}