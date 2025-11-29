import 'package:delivery/core/models/member.dart';
import 'package:json_annotation/json_annotation.dart';
part 'live_order_data.g.dart';

@JsonSerializable()
class LiveOrderData {
  const LiveOrderData({
    required this.data,
  });

  factory LiveOrderData.fromJson(Map<String, dynamic> json) =>
      _$LiveOrderDataFromJson(json);

  Map<String, dynamic> toJson() => _$LiveOrderDataToJson(this);

  final LiveOrderIds data;
}
