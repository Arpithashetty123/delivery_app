import 'package:delivery/utils/extensions.dart';
import 'package:flutter/material.dart';

class UpdaterWidget<Enum> extends StatelessWidget {
  const UpdaterWidget({
    super.key,
    this.comment,
    this.label = '',
    this.newLabel = '',
    this.newValue = 0,
    required this.reasons,
    this.value = 0,
    this.newValueChanged,
    this.commentChanged,
    this.reasonLabel,
    this.selectedReason,
    this.reasonChanged,
     this.reasonTitle,
    this.valueLimit,
    this.commentAutoFocus = false,
  });

  final double value;
  final String label;

  final double newValue;
  final String newLabel;

  final List<Enum>? reasons;
  final String? comment;
  final Enum? selectedReason;

  final ValueChanged<String?>? commentChanged;

  final ValueChanged<int?>? newValueChanged;

  final String Function(Enum t)? reasonLabel;

  final ValueChanged<Enum?>? reasonChanged;

  final String? reasonTitle;

  final int? valueLimit;

  final bool commentAutoFocus;

  @override
  Widget build(BuildContext context) {
    final labels = context.labels;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (newValueChanged != null) ...[
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  label,
                  style: context.style.labelMedium,
                ),
                Text(
                  newLabel,
                  style: context.style.labelMedium,
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                Expanded(
                  child: TextFormField(
                    initialValue: "$value",
                    readOnly: true,
                    enabled: false,
                    style: context.style.titleMedium,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: context.scheme.surface,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  width: 12,
                ),
                Expanded(
                  child: DropdownButtonFormField<int>(
                    value: newValue.toInt(),
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                      ),
                      filled: true,
                      fillColor: context.scheme.surface,
                    ),
                    items: List.generate(value.toInt(), (index) => index + 1)
                        .reversed
                        .where((element) =>
                            valueLimit != null ? element <= valueLimit! : true)
                        .map(
                          (e) => DropdownMenuItem(
                            value: e,
                            child: Text("$e"),
                          ),
                        )
                        .toList(),
                    onChanged: newValueChanged,
                  ),
                ),
              ],
            ),
          ),
        ],
        if (reasons != null) ...[
         if(reasonTitle != null) Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12).copyWith(top: 16),
            child: Text(
              reasonTitle!,
              style: context.style.bodySmall,
            ),
          ),
          Wrap(
            spacing: 8,
            runSpacing: 0,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: reasons!
                .map(
                  (e) => Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Theme(
                        data: context.theme.copyWith(
                          colorScheme: context.scheme.copyWith(
                            primary: context.scheme.tertiary,
                          ),
                        ),
                        child: Radio(
                          value: e == selectedReason,
                          groupValue: true,
                          onChanged: (v) {
                            reasonChanged?.call(e);
                          },
                        ),
                      ),
                      Text(
                        reasonLabel?.call(e) ?? "",
                        style: const TextStyle(
                          fontSize: 12,
                        ),
                      )
                    ],
                  ),
                )
                .toList(),
          ),
          if (commentChanged != null)
            Padding(
              padding: const EdgeInsets.all(12.0).copyWith(top: 0),
              child: TextFormField(
                autofocus: commentAutoFocus,
                initialValue: comment,
                minLines: 3,
                maxLines: 5,
                textInputAction: TextInputAction.done,
                onChanged: (v) {
                  commentChanged?.call(v);
                },
              ),
            ),
        ],
      ],
    );
  }
}
