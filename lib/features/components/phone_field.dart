import 'package:delivery/core/providers/country_data_provider.dart';
import 'package:delivery/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class PhoneField extends HookConsumerWidget {
  const PhoneField({
    super.key,
    this.onPhoneChanged,
    this.onCountryCodeChanged,
    this.initialPhone,
    this.border,
    this.enabled = true,
    this.validator,
    this.initialCountryCode,
    this.onChanged,
    this.initial,
    this.focusNode,
    this.onFieldSubmitted,
    this.hintText,
  });

  final String? initial;
  final String? initialPhone;
  final String? initialCountryCode;

  final bool enabled;

  final ValueChanged<String>? onPhoneChanged;
  final ValueChanged<String>? onCountryCodeChanged;
  final ValueChanged<String>? onChanged;

  final InputBorder? border;

  final String? Function(String?)? validator;

  final FocusNode? focusNode;
  final VoidCallback? onFieldSubmitted;

  final String? hintText;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final values = ref.watch(getCountryListProvider).asData?.value ?? [];

    final code = values
        .where(
          (element) => element.phoneCode == (initialCountryCode ?? "+91"),
        )
        .firstOrNull;

    // final values = Data.countryCodes.map((e) => e.value).toList();

    final phone = useRef(
      initialPhone ??
          initial
              ?.split(values
                      .where((element) =>
                          initial?.startsWith(element.phoneCode) ?? false)
                      .firstOrNull
                      ?.phoneCode ??
                  "+")
              .last,
    );

    final controller = useTextEditingController(text: phone.value);

    return TextFormField(
      enabled: enabled,
      focusNode: focusNode,
      controller: controller,
      decoration: InputDecoration(
        prefixIcon: Padding(
          padding: const EdgeInsets.only(left: 16, right: 8),
          child:

              //  Row(
              //     mainAxisSize: MainAxisSize.min,
              //     children: [
              //       Image.asset(
              //         code.flag,
              //         height: 20,
              //         width: 32,
              //       ),
              //       const SizedBox(width: 8),
              //       Text(
              //         code.value,
              //         style: context.style.bodyLarge,
              //       ),
              //     ],
              //   ),
              PopupMenuButton<String>(
            icon: code != null
                ? Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.network(
                        code.flag,
                        height: 20,
                        width: 32,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        code.phoneCode,
                        style: context.style.bodyLarge,
                      ),
                    ],
                  )
                : null,
            onSelected: code != null
                ? (v) {
                    print(v);
                    onCountryCodeChanged?.call(v);
                    onPhoneChanged?.call('');
                    onChanged?.call("${code.phoneCode}${""}");
                    controller.clear();
                  }
                : null,
            itemBuilder: (BuildContext context) {
              return values
                  .map(
                    (e) => PopupMenuItem<String>(
                      value: e.phoneCode,
                      child: Row(
                        children: [
                          Image.network(
                            e.flag,
                            height: 20,
                            width: 32,
                            fit: BoxFit.contain,
                          ),
                          const SizedBox(width: 8),
                          SizedBox(
                            width: 160,
                            child: Text(e.country),
                          ),
                          Text(e.phoneCode),
                        ],
                      ),
                    ),
                  )
                  .toList();
            },
          ),
        ),
        border: border,
        filled: border is OutlineInputBorder ? false : null,
        hintText: hintText,
      ),
      keyboardType: TextInputType.number,
      inputFormatters: [
        if (code != null) LengthLimitingTextInputFormatter(code.phoneNumLength),
        FilteringTextInputFormatter.digitsOnly,
      ],
      validator: validator ??
          (value) {
            if (value == null || value.isEmpty) {
              return 'Phone Number is required';
            }
            if (value.length != code?.phoneNumLength) {
              return 'Please enter a valid phone number';
            }

            if (code?.phoneCode == '+91' &&
                [
                  '0',
                  '1',
                  '2',
                ].contains(value.characters.first)) {
              return 'Please enter a valid phone number';
            }
            return null;
          },
      onFieldSubmitted: (v) {
        onFieldSubmitted?.call();
      },
      onChanged: (v) {
        phone.value = v;
        onPhoneChanged?.call(v);
        if (code != null) {
          onChanged?.call("${code.phoneCode}$v");
        }
      },
    );
  }
}