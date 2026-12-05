enum OrderStatus { created, assigned, pickedUp, outForDelivery, delivered }

extension OrderStatusX on OrderStatus {
  String get label => switch (this) {
        OrderStatus.created => 'Created',
        OrderStatus.assigned => 'Assigned',
        OrderStatus.pickedUp => 'Picked Up',
        OrderStatus.outForDelivery => 'Out for Delivery',
        OrderStatus.delivered => 'Delivered',
      };
}

class Order {
  const Order({
    required this.id,
    required this.customer,
    required this.phone,
    required this.address,
    required this.status,
    required this.value,
    required this.fee,
    this.payment = 'Cash',
  });

  final String id, customer, phone, address, payment;
  final OrderStatus status;
  final int value, fee;

  int get total => value + fee;

  Order copyWith({OrderStatus? status}) => Order(
        id: id,
        customer: customer,
        phone: phone,
        address: address,
        status: status ?? this.status,
        value: value,
        fee: fee,
        payment: payment,
      );
}
