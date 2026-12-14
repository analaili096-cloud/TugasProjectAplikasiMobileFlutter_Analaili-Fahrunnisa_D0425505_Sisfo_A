enum OrderDeliveryStatus { awaitingSeller, processing, shipped, delivered }

class StoreOrderItem {
  const StoreOrderItem({
    required this.productName,
    required this.quantity,
    required this.size,
    required this.sugar,
    required this.ice,
    required this.totalPrice,
  });

  final String productName;
  final int quantity;
  final String size;
  final String sugar;
  final String ice;
  final int totalPrice;
}

class StoreOrder {
  StoreOrder({
    required this.id,
    required this.customerName,
    required this.phone,
    required this.address,
    required this.paymentMethod,
    required List<StoreOrderItem> items,
    required this.subtotal,
    required this.delivery,
    required this.total,
    this.isVerified = false,
    this.deliveryStatus = OrderDeliveryStatus.awaitingSeller,
    DateTime? createdAt,
  }) : items = List.unmodifiable(items),
       createdAt = createdAt ?? DateTime.now();

  final String id;
  final String customerName;
  final String phone;
  final String address;
  final String paymentMethod;
  final List<StoreOrderItem> items;
  final int subtotal;
  final int delivery;
  final int total;
  final bool isVerified;
  final OrderDeliveryStatus deliveryStatus;
  final DateTime createdAt;

  StoreOrder copyWith({
    bool? isVerified,
    OrderDeliveryStatus? deliveryStatus,
  }) => StoreOrder(
    id: id,
    customerName: customerName,
    phone: phone,
    address: address,
    paymentMethod: paymentMethod,
    items: items,
    subtotal: subtotal,
    delivery: delivery,
    total: total,
    isVerified: isVerified ?? this.isVerified,
    deliveryStatus: deliveryStatus ?? this.deliveryStatus,
    createdAt: createdAt,
  );
}
