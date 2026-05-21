class OrderModel {
  int? id;
  String date;
  int total;

  OrderModel({
    this.id,
    required this.date,
    required this.total,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date': date,
      'total': total,
    };
  }

  factory OrderModel.fromMap(Map<String, dynamic> map) {
    return OrderModel(
      id: map['id'],
      date: map['date'],
      total: map['total'],
    );
  }
}