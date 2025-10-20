// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'example.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Order _$_OrderFromJson(Map<String, dynamic> json) => Order(
  json['firstName'] as String,
  json['lastName'] as String,
  DateTime.parse(json['date-of-birth'] as String),
  middleName: json['middleName'] as String?,
  lastOrder: json['last-order'] == null
      ? null
      : DateTime.parse(json['last-order'] as String),
  orders: (json['orders'] as List<dynamic>?)
      ?.map((e) => Order.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$_OrderToJson(Order instance) => <String, dynamic>{
  'firstName': instance.firstName,
  'middleName': ?instance.middleName,
  'lastName': instance.lastName,
  'date-of-birth': instance.dateOfBirth.toIso8601String(),
  'last-order': instance.lastOrder?.toIso8601String(),
  'orders': instance.orders,
};

class Order extends _Order {
  Order(
    String firstName,
    String lastName,
    DateTime dateOfBirth, {
    String? middleName,
    DateTime? lastOrder,
    List<_Order>? orders,
  }) : super(
         firstName,
         lastName,
         dateOfBirth,
         middleName: middleName,
         lastOrder: lastOrder,
         orders: orders,
       );
  factory Order.fromJson(Map<String, dynamic> json) => _$_OrderFromJson(json);
  Map<String, dynamic> toJson() => _$_OrderToJson(this);
}

OrderX _$OrderXFromJson(Map<String, dynamic> json) =>
    OrderX(OrderX._dateTimeFromEpochUs((json['date'] as num).toInt()))
      ..count = (json['count'] as num?)?.toInt()
      ..itemNumber = (json['itemNumber'] as num?)?.toInt()
      ..isRushed = json['isRushed'] as bool?
      ..prepTime = OrderX._durationFromMilliseconds(
        (json['prep-time'] as num?)?.toInt(),
      );

Map<String, dynamic> _$OrderXToJson(OrderX instance) => <String, dynamic>{
  'count': ?instance.count,
  'itemNumber': ?instance.itemNumber,
  'isRushed': ?instance.isRushed,
  'prep-time': ?OrderX._durationToMilliseconds(instance.prepTime),
  'date': ?OrderX._dateTimeToEpochUs(instance.date),
};
