import 'dart:convert';
import 'package:cash_log_app/core/util/logger.dart';
import 'package:cash_log_app/env_keys.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/user_response_dto.dart';
import 'package:cash_log_app/feature/data/mapper/user_mapper.dart';
import 'package:cash_log_app/feature/domain/model/user_info.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  static const _stroage = FlutterSecureStorage();
  static String get _accessTokenKey {
    final key = dotenv.env[EnvKeys.accessToken];
    if (key == null) throw Exception("Access token key not found in ..env");
    return key;
  }

  static String get _accessTokenExpiresIn {
    final key = dotenv.env[EnvKeys.accessTokenExpiresIn];
    if(key == null) throw Exception("accessTokenExpiresIn key not found in ..env");
    return key;
  }

  static String get _refreshTokenKey {
    final key = dotenv.env[EnvKeys.refreshToken];
    if (key == null) throw Exception("Refresh token key not found in ..env");
    return key;
  }

  static String get _refreshTokenExpiresIn {
    final key = dotenv.env[EnvKeys.refreshTokenExpiresIn];
    if(key == null) throw Exception("refreshTokenExpiresIn key not found in ..env");
    return key;
  }

  static String get _userInfoKey {
    final key = dotenv.env[EnvKeys.userInfoKey];
    if(key == null) throw Exception("userInfo key not found in ..env");
    return key;
  }

  static Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
    required String accessTokenExpiresIn,
    required String refreshTokenExpiresIn,
  }) async {

    appLog("Access Token 저장 완료 \n$accessToken");
    appLog("Refresh Token 저장 완료 \n$refreshToken");
    appLog("Access Token 만료일 저장 완료 \n$accessTokenExpiresIn");
    appLog("Refresh Token 만료일 저장 완료 \n$refreshTokenExpiresIn");

    await Future.wait([
      _stroage.write(key: _accessTokenKey, value: accessToken),
      _stroage.write(key: _accessTokenExpiresIn, value: accessTokenExpiresIn),
      _stroage.write(key: _refreshTokenKey, value: refreshToken),
      _stroage.write(key: _refreshTokenExpiresIn, value: refreshTokenExpiresIn),
    ]);
  }

  static Future<String?> getAccessToken() async {

    return await _stroage.read(key: _accessTokenKey);
  }

  static Future<String?> getRefreshToken() async {
    return await _stroage.read(key: _refreshTokenKey);
  }

  static Future<int?> getAccessTokenExpiresIn() async {

    final value = await _stroage.read(key: _accessTokenExpiresIn);

    if (value == null) return null;

    return int.tryParse(value);
  }

  static Future<int?> getRefreshTokenExpiresIn() async {

    final value = await _stroage.read(key: _refreshTokenExpiresIn);

    if (value == null) return null;

    return int.tryParse(value);
  }

  static Future<void> saveUserInfo(UserResponseDto userDto) async {
    final userInfo = UserMapper.toDomain(userDto);
    final dto = UserMapper.toDto(userInfo);
    final jsonString = jsonEncode(dto.toJson());
    await _stroage.write(key: _userInfoKey, value: jsonString);
    appLog("UserInfo 저장 완료 \n$jsonString");
  }

// UserInfo로 꺼내서 반환
  static Future<UserInfo?> getUserInfo() async {
    final jsonString = await _stroage.read(key: _userInfoKey);
    if (jsonString == null) return null;

    final dto = UserResponseDto.fromJson(jsonDecode(jsonString));
    return UserMapper.toDomain(dto);
  }

  static Future<UserResponseDto?> getUserInfoDomainModel() async {
    final jsonString = await _stroage.read(key: _userInfoKey);
    if (jsonString == null) return null;

    final dto = UserResponseDto.fromJson(jsonDecode(jsonString));
    return dto;
  }

  // static Future<void> saveUserInfo(UserInfoResponseDto user) async {
  //   final jsonString = jsonEncode(user.toJson());
  //   await _stroage.write(key: _userInfoKey, value: jsonString);
  // }
  //
  // static Future<UserInfo?> getUserInfo() async {
  //   final jsonString = await _stroage.read(key: _userInfoKey);
  //   if (jsonString == null) return null;
  //   return UserInfoMapper.toDomain(UserInfoResponseDto.fromJson(jsonDecode(jsonString)));
  // }

  static Future<void> clearAll() async {
    await Future.wait([
      _stroage.delete(key: _accessTokenKey),
      _stroage.delete(key: _accessTokenExpiresIn),
      _stroage.delete(key: _refreshTokenKey),
      _stroage.delete(key: _refreshTokenExpiresIn),
      _stroage.delete(key: _userInfoKey),
    ]);
  }

  static Future<void> clearTokens() async {
    await Future.wait([
      _stroage.delete(key: _accessTokenKey),
      _stroage.delete(key: _refreshTokenKey),
      _stroage.delete(key: _userInfoKey)
    ]);
  }
}