import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'order_model.dart';

class OrderController extends GetxController {
  final _db = FirebaseFirestore.instance;

  Future<void> createOrder(OrderModel order) async {
    try {
      await _db.collection("orders").add(order.toJson());
      Get.snackbar("Success", "Your order has been placed!");
    } catch (e) {
      Get.snackbar("Error", "Could not place order: $e");
    }
  }

  Stream<List<OrderModel>> getOrders() {
    return _db.collection("orders")
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
        .map((doc) => OrderModel.fromSnapshot(doc))
        .toList());
  }
}