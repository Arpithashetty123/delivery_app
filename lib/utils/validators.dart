import 'package:delivery/utils/extensions.dart';
import 'package:email_validator/email_validator.dart';


class Validators {
  static String? required(String? value) {
    return value == null || value.isEmpty ? "Required" : null;
  }


  static String? email(String? value) {
    return (value?.crim != null)
        ? (EmailValidator.validate(value!) ? null : "Enter valid email")
        : null;
  }

  static String? emailRequied(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    } else {
      return (EmailValidator.validate(value) ? null : "Enter valid email");
    }
  }
}
