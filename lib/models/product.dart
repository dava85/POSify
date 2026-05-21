class Product {
  final int? id;
  final String name;
  final int price;
  final int stock;
  final String image;

  Product({
    this.id,
    required this.name,
    required this.price,
    required this.stock,
    required this.image,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'stock': stock,
      'image': image,
    };
  }

  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'],
      name: map['name'],
      price: map['price'],
      stock: map['stock'],
      image: map['image'],
    );
  }
}