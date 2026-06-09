import 'package:json_annotation/json_annotation.dart';

part 'user_info.g.dart';

@JsonSerializable()
class UserInfo {
  final String uuid;
  final String nickname;
  final String phoneMasked;
  final String phone;
  final String role;
  final String status;
  final DateTime createdAt;
  final String? profileImage;
  final bool isOnline;
  final String? email;

  UserInfo({
    required this.uuid,
    required this.nickname,
    required this.phoneMasked,
    required this.phone,
    required this.role,
    required this.status,
    required this.createdAt,
    this.profileImage,
    required this.isOnline,
    this.email,
  });

  factory UserInfo.fromJson(Map<String, dynamic> json) =>
      _$UserInfoFromJson(json);

  Map<String, dynamic> toJson() => _$UserInfoToJson(this);
}