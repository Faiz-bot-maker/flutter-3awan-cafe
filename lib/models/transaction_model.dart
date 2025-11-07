class Transaction {
  final int id;
  final int menuId;
  final int quantity;
  final double totalPrice;
  final String paymentMethod;
  final DateTime createdAt;
  final String menuName; // optional, jika backend mengirim nama menu

  Transaction({
    required this.id,
    required this.menuId,
    required this.quantity,
    required this.totalPrice,
    required this.paymentMethod,
    required this.createdAt,
    required this.menuName,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      id: json['id'],
      menuId: json['menu_id'],
      quantity: json['quantity'],
      totalPrice: (json['total_price'] as num).toDouble(),
      paymentMethod: json['payment_method'],
      createdAt: DateTime.parse(json['created_at']),
      menuName: json['menu_name'] ?? '', // optional
    );
  }
}
