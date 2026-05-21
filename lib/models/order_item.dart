class OrderItem {
  int? id;
  int orderId;
  String productName;
  int qty;
  int price;

  OrderItem({
    this.id,
    required this.orderId,
    required this.productName,
    required this.qty,
    required this.price,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'order_id': orderId,
      'product_name': productName,
      'qty': qty,
      'price': price,
    };
  }

  factory OrderItem.fromMap(Map<String, dynamic> map) {
    return OrderItem(
      id: map['id'],
      orderId: map['order_id'],
      productName: map['product_name'],
      qty: map['qty'],
      price: map['price'],
    );
  }
}