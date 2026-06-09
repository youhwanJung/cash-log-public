// recent_keyword_repository.dart
import 'dart:convert';
import 'package:cash_log_app/feature/domain/model/recent_keyword.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@injectable
class RecentKeywordRepository {
  static const _key = 'recent_keywords';

  Future<List<RecentKeyword>> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_key) ?? [];
    return raw
        .map((e) => RecentKeyword.fromJson(jsonDecode(e)))
        .toList();
  }

  Future<void> save(List<RecentKeyword> keywords) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = keywords.map((e) => jsonEncode(e.toJson())).toList();
    await prefs.setStringList(_key, raw);
  }

  // 하루 지난 키워드 삭제
  Future<void> removeExpired() async {
    final all = await load();
    final now = DateTime.now();
    final filtered = all.where((k) {
      return now.difference(k.createdAt).inHours < 24;
    }).toList();
    await save(filtered);
  }
}