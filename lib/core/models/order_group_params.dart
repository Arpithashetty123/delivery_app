import 'package:delivery/core/models/order_params.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_group_params.freezed.dart';
part 'order_group_params.g.dart';

@freezed
abstract class OrderGroupParams with _$OrderGroupParams {
  const factory OrderGroupParams({
    required String customerId,
    required List<OrderParams> orders,
  }) = _OrderGroupParams;

  factory OrderGroupParams.fromJson(Map<String, dynamic> json) =>
      _$OrderGroupParamsFromJson(json);
}
