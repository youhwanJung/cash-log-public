import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

enum ExpenseType { personal, settlement }

@injectable
class ExpenseFromViewModel extends ChangeNotifier {
  int _selectedIndex = -1;
  int get selectedIndex => _selectedIndex;

  bool get isSelectionValid => _selectedIndex != -1;

  ExpenseType? get selectedExpenseType => switch (_selectedIndex) {
    0 => ExpenseType.personal,
    1 => ExpenseType.settlement,
    _ => null,
  };

  void selectCard(int index) {
    _selectedIndex = index;
    notifyListeners();
  }
}