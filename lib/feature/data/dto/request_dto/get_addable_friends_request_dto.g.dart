// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_addable_friends_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAddableFriendsRequestDto _$GetAddableFriendsRequestDtoFromJson(
        Map<String, dynamic> json) =>
    GetAddableFriendsRequestDto(
      nickname: json['nickname'] as String?,
      phoneLast4: (json['phoneLast4'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      page: (json['page'] as num?)?.toInt(),
      size: (json['size'] as num?)?.toInt(),
    );

Map<String, dynamic> _$GetAddableFriendsRequestDtoToJson(
        GetAddableFriendsRequestDto instance) =>
    <String, dynamic>{
      'nickname': instance.nickname,
      'phoneLast4': instance.phoneLast4,
      'page': instance.page,
      'size': instance.size,
    };
