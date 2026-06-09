// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'friend_candidate_list_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FriendCandidateListResponseDto _$FriendCandidateListResponseDtoFromJson(
        Map<String, dynamic> json) =>
    FriendCandidateListResponseDto(
      data: (json['data'] as List<dynamic>)
          .map((e) => UserResponseDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      page: (json['page'] as num).toInt(),
      size: (json['size'] as num).toInt(),
      totalElements: (json['totalElements'] as num).toInt(),
      totalPages: (json['totalPages'] as num).toInt(),
      isFirst: json['isFirst'] as bool,
      isLast: json['isLast'] as bool,
      hasUnread: json['hasUnread'] as bool?,
    );

Map<String, dynamic> _$FriendCandidateListResponseDtoToJson(
        FriendCandidateListResponseDto instance) =>
    <String, dynamic>{
      'data': instance.data,
      'page': instance.page,
      'size': instance.size,
      'totalElements': instance.totalElements,
      'totalPages': instance.totalPages,
      'isFirst': instance.isFirst,
      'isLast': instance.isLast,
      'hasUnread': instance.hasUnread,
    };
