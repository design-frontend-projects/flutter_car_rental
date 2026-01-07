import 'package:freezed_annotation/freezed_annotation.dart';

part 'make.g.dart';
part 'make.freezed.dart';

@freezed
class Make with _$Make {
  const factory Make({
    required String id,
    required String name,
    @JsonKey(name: 'logo_url') String? logoUrl,
  }) = _Make;

  factory Make.fromJson(Map<String, dynamic> json) => _$MakeFromJson(json);
}
