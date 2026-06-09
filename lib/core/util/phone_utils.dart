// lib/core/util/phone_utils.dart
class PhoneUtils {
  /// 전화번호를 010XXXXXXXX 형식으로 통일
  static List<String> normalizePhoneNumbers(List<String> rawNumbers) {
    return rawNumbers.map((number) {
      String normalized = number;

      // 1. 공백, -, ( ), . 제거
      normalized = normalized.replaceAll(RegExp(r'[\s\-\(\)\.]'), '');

      // 2. +82로 시작하면 0으로 바꾸기
      if (normalized.startsWith('+82')) {
        normalized = '0${normalized.substring(3)}';
      }

      // 3. 10자리 이상이면 010으로 시작하도록 조정
      if (!normalized.startsWith('010') && normalized.length >= 10) {
        normalized = '010${normalized.substring(normalized.length - 8)}';
      }

      return normalized;
    }).toList();
  }
}
