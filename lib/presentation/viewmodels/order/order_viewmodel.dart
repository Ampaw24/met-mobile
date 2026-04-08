import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/models/listing_model.dart';
import '../../../data/models/order_model.dart';
import '../../../providers/repository_providers.dart';

class OrderState {
  const OrderState({
    this.listing,
    this.paymentMethod = PaymentMethod.creditDebitCard,
    this.deliveryOption = DeliveryOption.standardDelivery,
    this.isLoading = false,
    this.isSuccess = false,
    this.errorMessage,
  });

  final ListingModel? listing;
  final PaymentMethod paymentMethod;
  final DeliveryOption deliveryOption;
  final bool isLoading;
  final bool isSuccess;
  final String? errorMessage;

  OrderState copyWith({
    ListingModel? listing,
    PaymentMethod? paymentMethod,
    DeliveryOption? deliveryOption,
    bool? isLoading,
    bool? isSuccess,
    String? errorMessage,
    bool clearError = false,
  }) {
    return OrderState(
      listing: listing ?? this.listing,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      deliveryOption: deliveryOption ?? this.deliveryOption,
      isLoading: isLoading ?? this.isLoading,
      isSuccess: isSuccess ?? this.isSuccess,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }
}

class OrderNotifier extends StateNotifier<OrderState> {
  OrderNotifier(this._ref, this._listingId) : super(const OrderState()) {
    _loadListing();
  }

  final Ref _ref;
  final String _listingId;

  Future<void> _loadListing() async {
    try {
      final listing =
          await _ref.read(listingRepositoryProvider).getListing(_listingId);
      state = state.copyWith(listing: listing);
    } catch (_) {}
  }

  void selectPaymentMethod(PaymentMethod m) =>
      state = state.copyWith(paymentMethod: m);

  void selectDeliveryOption(DeliveryOption d) =>
      state = state.copyWith(deliveryOption: d);

  Future<void> confirmOrder() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      await _ref.read(orderRepositoryProvider).createOrder(
            listingId: _listingId,
            paymentMethod: state.paymentMethod,
            deliveryOption: state.deliveryOption,
          );
      state = state.copyWith(isLoading: false, isSuccess: true);
    } catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
    }
  }
}

final orderNotifierProvider = StateNotifierProvider.autoDispose
    .family<OrderNotifier, OrderState, String>(
  (ref, listingId) => OrderNotifier(ref, listingId),
);
