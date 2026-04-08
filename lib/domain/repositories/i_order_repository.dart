import '../../data/models/order_model.dart';

abstract class IOrderRepository {
  Future<OrderModel> createOrder({
    required String listingId,
    required PaymentMethod paymentMethod,
    required DeliveryOption deliveryOption,
  });
  Future<OrderModel> getOrder(String id);
  Future<List<OrderModel>> getOrders();
}
