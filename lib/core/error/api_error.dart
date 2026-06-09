class ApiError {
  final int? status;
  final String code;
  final String message;

  const ApiError({
    this.status,
    required this.code,
    required this.message,
  });
}
