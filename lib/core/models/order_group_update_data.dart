
import 'package:delivery/core/models/order_update_data.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_group_update_data.freezed.dart';
part 'order_group_update_data.g.dart';


@freezed
abstract class OrderGroupUpdateData with _$OrderGroupUpdateData {
  const factory OrderGroupUpdateData({
    required String customerId,
    required List<OrderUpdateData> orders,
    bool? cashCollected,
    bool? walletUsed,
  }) = _OrderGroupUpdateData;

  factory OrderGroupUpdateData.fromJson(Map<String, dynamic> json) =>
      _$OrderGroupUpdateDataFromJson(json);
}
