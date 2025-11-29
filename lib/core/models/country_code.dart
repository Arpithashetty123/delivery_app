import 'package:freezed_annotation/freezed_annotation.dart';

part 'country_code.freezed.dart';
part 'country_code.g.dart';

@freezed
class CountryCodeData with _$CountryCodeData {
  const factory CountryCodeData({
    required String code,
    required String country,
    required String currency,
    required String timezone,
    required String phoneCode,
    required int phoneNumLength,
    required String flag,
  }) = _CountryCodeData;

  factory CountryCodeData.fromJson(Map<String, Object?> json) =>
      _$CountryCodeDataFromJson(json);

  @override
  Map<String, dynamic> toJson() => super.toJson();
}