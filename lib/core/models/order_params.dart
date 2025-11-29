import 'package:delivery/core/enums/delivery_type.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_params.freezed.dart';
part 'order_params.g.dart';


@freezed
abstract class OrderParams with _$OrderParams {
  const factory OrderParams({
    required String id,
    required String deliveryId,
     DeliveryType? deliveryType,
     String? deliveryAt,

  }) = _OrderParams;

  factory OrderParams.fromJson(Map<String, dynamic> json) =>
      _$OrderParamsFromJson(json);
}

@freezed
abstract class OrderNote with _$OrderNote {
  const factory OrderNote({
    
    String? customerNote,
    String? orderInstructions,
    String? deliveryInstructions,
    
    }) = _OrderNote;

  factory OrderNote.fromJson(Map<String, Object?> json) =>
      _$OrderNoteFromJson(json);


}