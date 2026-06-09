// recent_keyword.dart
class RecentKeyword {
  final String keyword;
  final DateTime createdAt;

  RecentKeyword({required this.keyword, required this.createdAt});

  Map<String, dynamic> toJson() => {
    'keyword': keyword,
    'createdAt': createdAt.toIso8601String(),
  };

  factory RecentKeyword.fromJson(Map<String, dynamic> json) => RecentKeyword(
    keyword: json['keyword'],
    createdAt: DateTime.parse(json['createdAt']),
  );
}