import 'package:delivery/utils/extensions.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:pinput/pinput.dart';

class PinPutField extends StatelessWidget {
  final Function(String v)? onCompleted;
  const PinPutField({
    super.key,
    this.onCompleted,
    this.controller,
    this.autofocus = false,
    this.length,
  });
  final TextEditingController? controller;
  final bool autofocus;

  final int?  length;
  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle: TextStyle(
        fontSize: 20,
        color: context.scheme.primary,
        fontWeight: FontWeight.w600,
      ),
      decoration: BoxDecoration(
        border: Border.all(
          color: context.scheme.outlineVariant,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyDecorationWith(
      border: Border.all(
        color: context.scheme.primary,
      ),
      borderRadius: BorderRadius.circular(8),
    );

    final submittedPinTheme = defaultPinTheme.copyWith(
      decoration: defaultPinTheme.decoration
          ?.copyWith(color: context.scheme.primaryContainer.withOpacity(0.25)),
    );
    final inputFormatter = FilteringTextInputFormatter.allow(RegExp(r'[0-9]'));
    return Pinput(
      autofocus: autofocus,
      controller: controller,
      length: length ??   6,
      defaultPinTheme: defaultPinTheme,
      focusedPinTheme: focusedPinTheme,
      submittedPinTheme: submittedPinTheme,
      pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
      showCursor: true,
      onCompleted: onCompleted,
      inputFormatters:[inputFormatter]
    );
  }
}
