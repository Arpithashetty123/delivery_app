// This file is "main.dart"
import 'package:freezed_annotation/freezed_annotation.dart';

part 'member.freezed.dart';

part 'member.g.dart';

@freezed
class Member with _$Member {
  const factory Member(
      {@JsonKey(name: '_id') required String id,
      required String storeId,
      String? uid,
      String? storeName,
      String? roleName,
      required String type,
      @JsonKey(includeToJson: false) required DateTime? createdAt,
      required DateTime? updatedAt,
      required String? roleId}) = _Member;

  factory Member.fromJson(Map<String, Object?> json) => _$MemberFromJson(json);
}

@freezed
class LiveOrderIds with _$LiveOrderIds {
  const factory LiveOrderIds({
   required List<String> orderIds,
  }) = _LiveOrderIds;

  factory LiveOrderIds.fromJson(Map<String, Object?> json) =>
      _$LiveOrderIdsFromJson(json);
}
