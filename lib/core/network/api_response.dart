import 'package:json_annotation/json_annotation.dart';

part 'api_response.g.dart';

@JsonSerializable(genericArgumentFactories: true)
class ApiResponse<T> {
  final int status;
  final String code;
  final String message;
  final T? data;
  final String timestamp;

  ApiResponse({
    required this.status,
    required this.code,
    required this.message,
    this.data,
    required this.timestamp,
  });

  bool get isSuccess => status >= 200 && status < 300;

  factory ApiResponse.fromJson(
      Map<String, dynamic> json,
      T Function(Object? json) fromJsonT,
      ) =>
      _$ApiResponseFromJson(json, fromJsonT);

  Map<String, dynamic> toJson(
      Object? Function(T value) toJsonT,
      ) =>
      _$ApiResponseToJson(this, toJsonT);
}