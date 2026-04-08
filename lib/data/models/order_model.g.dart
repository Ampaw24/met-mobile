// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrderModel _$OrderModelFromJson(Map<String, dynamic> json) => _OrderModel(
  id: json['id'] as String,
  listingId: json['listingId'] as String,
  buyerId: json['buyerId'] as String,
  sellerId: json['sellerId'] as String,
  amount: (json['amount'] as num).toDouble(),
  paymentMethod: $enumDecode(_$PaymentMethodEnumMap, json['paymentMethod']),
  deliveryOption: $enumDecode(_$DeliveryOptionEnumMap, json['deliveryOption']),
  status: $enumDecode(_$OrderStatusEnumMap, json['status']),
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$OrderModelToJson(_OrderModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'listingId': instance.listingId,
      'buyerId': instance.buyerId,
      'sellerId': instance.sellerId,
      'amount': instance.amount,
      'paymentMethod': _$PaymentMethodEnumMap[instance.paymentMethod]!,
      'deliveryOption': _$DeliveryOptionEnumMap[instance.deliveryOption]!,
      'status': _$OrderStatusEnumMap[instance.status]!,
      'createdAt': instance.createdAt?.toIso8601String(),
    };

const _$PaymentMethodEnumMap = {
  PaymentMethod.creditDebitCard: 'credit_debit_card',
  PaymentMethod.applePay: 'apple_pay',
  PaymentMethod.cashOnDelivery: 'cash_on_delivery',
};

const _$DeliveryOptionEnumMap = {
  DeliveryOption.standardDelivery: 'standard',
  DeliveryOption.storePickup: 'store_pickup',
};

const _$OrderStatusEnumMap = {
  OrderStatus.pending: 'pending',
  OrderStatus.confirmed: 'confirmed',
  OrderStatus.shipped: 'shipped',
  OrderStatus.delivered: 'delivered',
  OrderStatus.cancelled: 'cancelled',
};
