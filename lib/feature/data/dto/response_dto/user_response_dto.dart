import 'package:json_annotation/json_annotation.dart';

part 'user_response_dto.g.dart';

@JsonSerializable()
class UserResponseDto {
  final String uuid;
  final String nickname;
  final String phoneMasked;
  final String phone;
  final String role;
  final String status;
  final DateTime createdAt;
  final String? profileImage;
  final bool isOnline;
  final int? requestId;
  final bool? isRequested;
  final String? email;

  UserResponseDto({
    required this.uuid,
    required this.nickname,
    required this.phoneMasked,
    required this.phone,
    required this.role,
    required this.status,
    this.profileImage,
    required this.isOnline,
    required this.createdAt,
    this.requestId,
    this.isRequested,
    this.email,
  });

  factory UserResponseDto.fromJson(Map<String, dynamic> json) =>
      _$UserResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$UserResponseDtoToJson(this);
}
