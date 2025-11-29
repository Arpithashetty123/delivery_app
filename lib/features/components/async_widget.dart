import 'dart:io';

import 'package:delivery/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:dio/dio.dart';

class AsyncWidget<T> extends StatelessWidget {
  const AsyncWidget(
      {super.key,
      required this.value,
      required this.data,
      this.error,
      this.onRefresh});
  final AsyncValue<T> value;
  final Widget Function(T data) data;
  final Widget? error;
  final VoidCallback? onRefresh;
  @override
  Widget build(BuildContext context) {
    return value.when(
      data: data,
      error: (e, s) {
        if (e is SocketException) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.error_outline_rounded,
                  size: 56,
                  color: context.scheme.outline,
                ),
                const SizedBox(height: 16),
                Text(
                  e.message,
                  style: context.style.titleLarge!.copyWith(
                    color: context.scheme.outline,
                  ),
                  textAlign: TextAlign.center,
                ),
                if (onRefresh != null) ...[
                  const SizedBox(height: 16),
                  TextButton(
                    onPressed: () {
                      onRefresh?.call();
                    },
                    child: const Text("Retry"),
                  ),
                ]
              ],
            ),
          );
        }
        // Extract clean error message from DioException
        String errorMessage;
        if (e is DioException) {
          errorMessage = e.message ?? 'An error occurred';
        } else {
          errorMessage = e.toString();
        }
        
        return error ??
            Center(
              child: Text(
                errorMessage,
                style: TextStyle(
                  color: context.scheme.outline,
                ),
                textAlign: TextAlign.center,
              ),
            );
      },
      loading: () => const Center(
        child: Padding(
          padding: EdgeInsets.all(8.0),
          child: CircularProgressIndicator(),
        ),
      ),
    );
  }
}
