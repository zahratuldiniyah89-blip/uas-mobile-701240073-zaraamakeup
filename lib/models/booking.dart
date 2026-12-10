class Booking {
  final String uid;
  final String code;
  final String customerName;
  final String phone;
  final String address;
  final String schedule;
  final String paymentMethod;
  final String items;
  final int total;
  final String status;
  final String createdAt;

  const Booking({
    this.uid = '',
    required this.code,
    required this.customerName,
    required this.phone,
    required this.address,
    required this.schedule,
    required this.paymentMethod,
    required this.items,
    required this.total,
    required this.status,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
        'uid': uid,
        'code': code,
        'customerName': customerName,
        'phone': phone,
        'address': address,
        'schedule': schedule,
        'paymentMethod': paymentMethod,
        'items': items,
        'total': total,
        'status': status,
        'createdAt': createdAt,
      };

  factory Booking.fromMap(Map<String, dynamic> map) => Booking(
        uid: map['uid'] as String,
        code: map['code'] as String,
        customerName: map['customerName'] as String,
        phone: map['phone'] as String,
        address: map['address'] as String,
        schedule: map['schedule'] as String,
        paymentMethod: map['paymentMethod'] as String,
        items: map['items'] as String,
        total: map['total'] as int,
        status: map['status'] as String,
        createdAt: map['createdAt'] as String,
      );
}
