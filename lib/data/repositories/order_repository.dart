import '../../domain/repositories/i_order_repository.dart';
import '../models/order_model.dart';
import '../services/api/order_api_service.dart';

class OrderRepository implements IOrderRepository {
  OrderRepository(this._apiService);
  final OrderApiService _apiService;

  @override
  Future<OrderModel> createOrder({
    required String listingId,
    required PaymentMethod paymentMethod,
    required DeliveryOption deliveryOption,
  }) async {
    final data = await _apiService.createOrder({
      'listing_id': listingId,
      'payment_method': paymentMethod.name,
      'delivery_option': deliveryOption.name,
    });
    return OrderModel.fromJson(data);
  }

  @override
  Future<OrderModel> getOrder(String id) async {
    final data = await _apiService.getOrder(id);
    return OrderModel.fromJson(data);
  }

  @override
  Future<List<OrderModel>> getOrders() async {
    final data = await _apiService.getOrders();
    return data.map(OrderModel.fromJson).toList();
  }
}
