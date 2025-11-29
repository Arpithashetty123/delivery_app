import 'package:freezed_annotation/freezed_annotation.dart';

part 'addon_resoponse.freezed.dart';
part 'addon_resoponse.g.dart';

@freezed
class AddonResoponse with _$AddonResoponse {
  const factory AddonResoponse({
    required String storeId,
    required bool isLiveTrackingEnabled,
    required bool otpOnDelivery,
  }) = _AddonResoponse;

  factory AddonResoponse.fromJson(Map<String, dynamic> json) =>
      _$AddonResoponseFromJson(json);
  @override
  Map<String, dynamic> toJson() => super.toJson();
}
