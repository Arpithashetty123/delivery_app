// This file is "main.dart"
import 'package:delivery/core/models/order_group_update_data.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'complete_order_state.freezed.dart';

@freezed
class CompleteOrderState with _$CompleteOrderState {
  const factory CompleteOrderState({
    @Default(false) bool loading,
    required OrderGroupUpdateData data,
  }) = _CompleteOrderState;
}
