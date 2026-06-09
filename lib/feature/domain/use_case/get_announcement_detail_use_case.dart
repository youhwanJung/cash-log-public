import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/announcement_detail_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/announcement_list_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/send_friend_request_response_dto.dart';
import 'package:cash_log_app/feature/domain/repository/announcement_repository.dart';
import 'package:cash_log_app/feature/domain/repository/friend_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GetAnnouncementDetailUseCase {
  final AnnouncementRepository _repository;

  GetAnnouncementDetailUseCase(this._repository);

  Future<ApiResult<AnnouncementDetailResponseDto>> execute(int noticeId) async {
    return await _repository.getAnnouncementDetail(noticeId);
  }
}
