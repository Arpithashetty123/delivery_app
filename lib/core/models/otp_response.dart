class OtpResponse {
  final String message;
  final String phone;
  final String countryCode;

  OtpResponse({
    required this.message,
    required this.phone,
    required this.countryCode,
  });

  factory OtpResponse.fromJson(Map<String, dynamic> json) {
    return OtpResponse(
      message: json['message'],
      phone: json['phone'],
      countryCode: json['countryCode'],
    );
  }
}
