import 'dart:ui';

class SelectionColors {
  final Color fillNormal;
  final Color fillDisabled;
  final Color fillSelected;
  final Color fgNormal;
  final Color fgSelectedInverse;
  final Color fgSelectedPrimary;

  const SelectionColors({
    required this.fillNormal,
    required this.fillDisabled,
    required this.fillSelected,
    required this.fgNormal,
    required this.fgSelectedInverse,
    required this.fgSelectedPrimary,
  });
}