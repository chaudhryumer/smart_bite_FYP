import 'package:cloud_firestore/cloud_firestore.dart';

class OrderModel {
  String? id;
  final String orderName;
  final String orderNumber;
  final String category;
  final String description;
  final String status;
  final DateTime createdAt;

  OrderModel({
    this.id,
    required this.orderName,
    required this.orderNumber,
    required this.category,
    required this.description,
    this.status = 'Pending',
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
    'orderName': orderName,
    'orderNumber': orderNumber,
    'category': category,
    'description': description,
    'status': status,
    'createdAt': Timestamp.fromDate(createdAt),
  };

  factory OrderModel.fromSnapshot(DocumentSnapshot snap) {
    var data = snap.data() as Map<String, dynamic>;
    return OrderModel(
      id: snap.id,
      orderName: data['orderName'],
      orderNumber: data['orderNumber'],
      category: data['category'],
      description: data['description'],
      status: data['status'],
      createdAt: (data['createdAt'] as Timestamp).toDate(),
    );
  }
}