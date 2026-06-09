// app_line_tab.dart
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:flutter/material.dart';

class AppLineTab extends StatelessWidget {
  final List<String> labels;
  final List<int>? counts;
  final int selectedIndex;
  final ValueChanged<int> onChanged;
  final EdgeInsets padding;

  const AppLineTab({
    super.key,
    required this.labels,
    this.counts,
    required this.selectedIndex,
    required this.onChanged,
    this.padding = const EdgeInsets.symmetric(horizontal: AppSpacing.s20),
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: padding,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(labels.length, (index) {
              final isSelected = index == selectedIndex;
              return GestureDetector(
                onTap: () => onChanged(index),
                behavior: HitTestBehavior.opaque,
                child: Padding(
                  padding: EdgeInsets.only(
                    bottom: AppSpacing.s8,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(width: AppSpacing.s6,),
                      Text(
                        labels[index],
                        style: AppTypography.label1Bold.copyWith(
                          color: isSelected
                              ? colors.forgroundColors.neutral
                              : colors.forgroundColors.neutralSubtler,
                        ),
                      ),
                      if (counts != null && index < counts!.length) ...[
                        SizedBox(width: AppSpacing.s4),
                        Text(
                          '${counts![index]}',
                          style: AppTypography.b1Medium.copyWith(
                            color: isSelected
                                ? colors.forgroundColors.primary
                                : colors.forgroundColors.neutralSubtler,
                          ),
                        ),
                      ],
                      SizedBox(width: AppSpacing.s6,),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
        Stack(
          children: [
            Container(
              width: double.infinity,
              height: 2,
              color: colors.borderColors.neutral,
            ),
            Padding(
              padding: EdgeInsets.only(left: padding.left),
              child: _AppLineTabIndicator(
                labels: labels,
                counts: counts,
                selectedIndex: selectedIndex,
                colors: colors,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _AppLineTabIndicator extends StatefulWidget {
  final List<String> labels;
  final List<int>? counts;
  final int selectedIndex;
  final AppColorScheme colors;

  const _AppLineTabIndicator({
    required this.labels,
    required this.counts,
    required this.selectedIndex,
    required this.colors,
  });

  @override
  State<_AppLineTabIndicator> createState() => _AppLineTabIndicatorState();
}

class _AppLineTabIndicatorState extends State<_AppLineTabIndicator> {
  late List<GlobalKey> _keys;
  double _indicatorLeft = 0;
  double _indicatorWidth = 0;

  @override
  void initState() {
    super.initState();
    _keys = List.generate(widget.labels.length, (_) => GlobalKey());
    WidgetsBinding.instance.addPostFrameCallback((_) => _updateIndicator());
  }

  @override
  void didUpdateWidget(_AppLineTabIndicator oldWidget) {
    super.didUpdateWidget(oldWidget);
    WidgetsBinding.instance.addPostFrameCallback((_) => _updateIndicator());
  }

  void _updateIndicator() {
    double left = 0;
    for (int i = 0; i < widget.selectedIndex; i++) {
      final box = _keys[i].currentContext?.findRenderObject() as RenderBox?;
      if (box != null) left += box.size.width + AppSpacing.s20;
    }
    final selectedBox = _keys[widget.selectedIndex].currentContext?.findRenderObject() as RenderBox?;
    if (selectedBox != null) {
      setState(() {
        _indicatorLeft = left;
        _indicatorWidth = selectedBox.size.width;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 2,
      child: Stack(
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(widget.labels.length, (index) {
              return Padding(
                padding: EdgeInsets.only(

                ),
                child: Opacity(
                  opacity: 0,
                  child: Row(
                    key: _keys[index],
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(widget.labels[index], style: AppTypography.b1Medium),
                      if (widget.counts != null && index < widget.counts!.length) ...[
                        SizedBox(width: AppSpacing.s4),
                        Text('${widget.counts![index]}', style: AppTypography.b1Medium),
                      ],
                    ],
                  ),
                ),
              );
            }),
          ),
          // 인디케이터
          AnimatedPositioned(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeInOut,
            left: _indicatorLeft,
            width: _indicatorWidth,
            top: 0,
            bottom: 0,
            child: Container(
              decoration: BoxDecoration(
                color: widget.colors.borderColors.neutralStronger,
                borderRadius: BorderRadius.circular(1),
              ),
            ),
          ),
        ],
      ),
    );
  }
}