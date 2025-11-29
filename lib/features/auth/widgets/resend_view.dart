import 'package:delivery/utils/extensions.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class ResendView extends StatefulWidget {
  const ResendView({
    super.key, 
    required this.otpSentAt, 
    required this.resendOTP,
  });

  final DateTime otpSentAt;
  final Future<void> Function()? resendOTP;

  @override
  State<ResendView> createState() => _ResendViewState();
}

class _ResendViewState extends State<ResendView> {
  bool _isResending = false;
  static const int _resendCooldownSeconds = 120;

  @override
  Widget build(BuildContext context) {
    final labels = context.labels;

    return StreamBuilder<int>(
      stream: Stream.periodic(
        const Duration(seconds: 1),
        (computationCount) => computationCount,
      ),
      builder: (context, snapshot) {
        final duration = DateTime.now().difference(widget.otpSentAt);
        final remainSecs = _resendCooldownSeconds - duration.inSeconds;
        
        // Check if resend is available
        final canResend = remainSecs <= 0 && widget.resendOTP != null && !_isResending;
        
        return remainSecs > 1
            ? Row(
                children: [
                  Icon(
                    Icons.timer_outlined,
                    size: 16,
                    color: context.scheme.outline,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    labels.didntGetTheInSec(remainSecs),
                    style: context.style.labelLarge!.copyWith(
                      color: context.scheme.outline,
                    ),
                  ),
                ],
              )
            : RichText(
                text: TextSpan(
                  text: "",
                  children: labels.didntGetThe
                      .split('|')
                      .map(
                        (e) => TextSpan(
                            text: "$e ",
                            style: [labels.resendOTP].contains(e)
                                ? context.style.labelLarge!.copyWith(
                                    color: canResend 
                                        ? context.scheme.primary 
                                        : context.scheme.outline,
                                    decoration: canResend 
                                        ? TextDecoration.underline 
                                        : null,
                                  )
                                : context.style.labelLarge!
                                    .copyWith(color: context.scheme.outline),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () async {
                                if ([labels.resendOTP].contains(e) && canResend) {
                                  await _handleResend();
                                }
                              }),
                      )
                      .toList(),
                ),
              );
      },
    );
  }

  Future<void> _handleResend() async {
    if (_isResending || widget.resendOTP == null) {
      return;
    }

    setState(() {
      _isResending = true;
    });

    try {
      await widget.resendOTP!();
      // Success message is handled by the parent widget
    } catch (e) {
      // Error message is handled by the parent widget
      // Just log for debugging
      debugPrint('Resend error: $e');
    } finally {
      if (mounted) {
        setState(() {
          _isResending = false;
        });
      }
    }
  }
}
