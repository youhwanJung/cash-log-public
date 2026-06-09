import 'package:json_annotation/json_annotation.dart';

@JsonSerializable()
class Participants {
  final String nickname;
  final int owedAmount;
  final String paymentStatus;
  final String userId;
  final bool isManuallySet;
  final String? imageUrl;

  Participants({
    required this.nickname,
    required this.owedAmount,
    required this.paymentStatus,
    required this.userId,
    this.isManuallySet = false,
    this.imageUrl
  });

  Participants copyWith({
    String? nickname,
    int? owedAmount,
    String? paymentStatus,
    String? userId,
    bool? isManuallySet,
    String? imageUrl,
  }) {
    return Participants(
      nickname: nickname ?? this.nickname,
      owedAmount: owedAmount ?? this.owedAmount,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      userId: userId ?? this.userId,
      isManuallySet: isManuallySet ?? this.isManuallySet,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }
}