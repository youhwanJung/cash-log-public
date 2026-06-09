import 'package:cash_log_app/feature/data/dto/request_dto/expense_item_request_dto.dart';
import 'package:json_annotation/json_annotation.dart';

part 'reset_password_request_dto.g.dart';

@JsonSerializable()
class ResetPasswordRequestDto {
  final String email;
  final String phoneNumber;
  final String newPassword;

  ResetPasswordRequestDto({
    required this.email,
    required this.phoneNumber,
    required this.newPassword
  });

  factory ResetPasswordRequestDto.fromJson(Map<String, dynamic> json) =>
      _$ResetPasswordRequestDtoFromJson(json);

  Map<String, dynamic> toJson() =>
      _$ResetPasswordRequestDtoToJson(this);
}
