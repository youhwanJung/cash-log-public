import 'package:cash_log_app/feature/data/dto/response_dto/participant_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/settlement_image_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/settlement_item_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/settlement_option_response_dto.dart';
import 'package:json_annotation/json_annotation.dart';

part 'disable_user_response_dto.g.dart';

@JsonSerializable()
class DisableUserResponseDto {
  final String uuid;
  final String email;
  final String status;
  final String withdrawnTime;


  DisableUserResponseDto({
    required this.uuid,
    required this.email,
    required this.status,
    required this.withdrawnTime,
  });

factory DisableUserResponseDto.fromJson(Map<String, dynamic> json) =>
_$DisableUserResponseDtoFromJson(json);

Map<String, dynamic> toJson() => _$DisableUserResponseDtoToJson(this);
}
