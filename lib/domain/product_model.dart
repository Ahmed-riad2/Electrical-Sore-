// This is our Blueprint for what a "Product" looks like in our app
class Product {
  final int id;
  final String title;
  final double price;
  final String description;
  final String image; // A link to the image on the internet

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.image,
  });

  // factory is a special Dart tool. It takes the messy internet text (JSON)
  // and builds a clean Product object out of it!
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      title: json['title'],
      // Sometimes the internet sends prices as whole numbers (100) instead of decimals (100.0).
      // .toDouble() prevents our app from crashing if that happens!
      price: json['price'].toDouble(), 
      description: json['description'],
      image: json['image'],
    );
  }
}