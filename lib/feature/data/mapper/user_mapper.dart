import 'package:cash_log_app/feature/data/dto/response_dto/user_response_dto.dart';
import 'package:cash_log_app/feature/domain/model/user_info.dart';

class UserMapper {
  // DTO → Domain
  static UserInfo toDomain(UserResponseDto dto) {
    return UserInfo(
      uuid: dto.uuid,
      nickname: dto.nickname,
      phoneMasked: dto.phoneMasked,
      phone: dto.phone,
      role: dto.role,
      status: dto.status,
      createdAt: dto.createdAt,
      profileImage: dto.profileImage,
      isOnline: dto.isOnline,
      email: dto.email,
    );
  }

  // Domain → DTO (필요한 경우)
  static UserResponseDto toDto(UserInfo domain) {
    return UserResponseDto(
      uuid: domain.uuid,
      nickname: domain.nickname,
      phoneMasked: domain.phoneMasked,
      phone: domain.phone,
      role: domain.role,
      status: domain.status,
      createdAt: domain.createdAt,
      profileImage: domain.profileImage,
      isOnline: domain.isOnline,
      email: domain.email
    );
  }
}