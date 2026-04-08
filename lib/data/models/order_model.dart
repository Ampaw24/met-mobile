import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_model.freezed.dart';
part 'order_model.g.dart';

enum PaymentMethod {
  @JsonValue('credit_debit_card') creditDebitCard,
  @JsonValue('apple_pay') applePay,
  @JsonValue('cash_on_delivery') cashOnDelivery,
}

extension PaymentMethodLabel on PaymentMethod {
  String get label {
    return switch (this) {
      PaymentMethod.creditDebitCard => 'Credit/Debit Card',
      PaymentMethod.applePay => 'Apple Pay',
      PaymentMethod.cashOnDelivery => 'Cash on Delivery',
    };
  }
}

enum DeliveryOption {
  @JsonValue('standard') standardDelivery,
  @JsonValue('store_pickup') storePickup,
}

extension DeliveryOptionLabel on DeliveryOption {
  String get label {
    return switch (this) {
      DeliveryOption.standardDelivery => 'Standard Delivery',
      DeliveryOption.storePickup => 'Store Pickup',
    };
  }

  String get subtitle {
    return switch (this) {
      DeliveryOption.standardDelivery => '3-5 business days',
      DeliveryOption.storePickup => 'Pick up in person',
    };
  }
}

enum OrderStatus {
  @JsonValue('pending') pending,
  @JsonValue('confirmed') confirmed,
  @JsonValue('shipped') shipped,
  @JsonValue('delivered') delivered,
  @JsonValue('cancelled') cancelled,
}

@freezed
abstract class OrderModel with _$OrderModel {
  const factory OrderModel({
    required String id,
    required String listingId,
    required String buyerId,
    required String sellerId,
    required double amount,
    required PaymentMethod paymentMethod,
    required DeliveryOption deliveryOption,
    required OrderStatus status,
    DateTime? createdAt,
  }) = _OrderModel;

  factory OrderModel.fromJson(Map<String, dynamic> json) =>
      _$OrderModelFromJson(json);
}
