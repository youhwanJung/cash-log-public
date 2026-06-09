sealed class ErrorCode {
  const ErrorCode();
}

class ErrorState {
  final String title;
  final String message;
  final String errorCode;

  ErrorState({
    required this.title,
    required this.message,
    required this.errorCode,
  });
}
