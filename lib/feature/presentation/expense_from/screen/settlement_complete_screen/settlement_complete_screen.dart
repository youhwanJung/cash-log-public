import 'package:cash_log_app/core/common_widget/app_bar/app_bar.dart';
import 'package:cash_log_app/core/common_widget/button/app_button.dart';
import 'package:cash_log_app/core/common_widget/icon/app_ghost_icon.dart';
import 'package:cash_log_app/core/navigation/TabReselectNotifier.dart';
import 'package:cash_log_app/core/navigation/app_route_path.dart';
import 'package:cash_log_app/core/theme/app_icon_size.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class SettlementCompleteScreen extends StatefulWidget {
  final int participantCount;
  const SettlementCompleteScreen({super.key, required this.participantCount});

  @override
  State<SettlementCompleteScreen> createState() => _SettlementCompleteScreenState();
}

class _SettlementCompleteScreenState extends State<SettlementCompleteScreen> {

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: CommonAppBar(
          type: AppBarType.subIcon,
          leadingWidget: AppGhostIcon(
            onPressed: () {
              context.go(AppRoutePath.MAIN);
            },
            type: AppGhostIconType.secondary,
            size: AppGhostIconSize.lg,
            isLoading: false,
            icon: FluentIcons.chevron_left_24_regular,
          ),
        ),
        backgroundColor: colors.backgroundColors.normal,
        body: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.only(
                    top: AppSpacing.s16,
                    right: AppSpacing.s20,
                    left: AppSpacing.s20,
                    bottom: AppSpacing.s20,
                  ),
                  child: SizedBox(
                    width: double.infinity,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(height: AppSpacing.s20),
                        SizedBox(
                          width: 60,
                          height: 60,
                          child: Center(
                            child: Container(
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: colors.forgroundColors.primary,
                              ),
                              child: Center(
                                child: Icon(
                                  FluentIcons.checkmark_24_filled,
                                  size: AppIconSize.icon28,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: AppSpacing.s12,),
                        Text(
                          "정산 요청이\n완료되었어요",
                          textAlign: TextAlign.center,
                          style: AppTypography.h1.copyWith(
                            color: colors.forgroundColors.neutral,
                          ),
                        ),
                        SizedBox(height: AppSpacing.s6,),
                        Text(
                          "${widget.participantCount}명의 친구에게 정산 요청을 보냈어요.",
                          textAlign: TextAlign.center,
                          style: AppTypography.b2Regular.copyWith(
                            color: colors.forgroundColors.neutralSubtler,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            // 버튼이 키보드 위에 붙음
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.only(
                  left: AppSpacing.s20,
                  right: AppSpacing.s20,
                  bottom: AppSpacing.s20,
                ),
                child:  AppButton(
                  onPressed: () async {
                    context.read<TabReselectNotifier>().forceRefresh(0);
                    context.read<TabReselectNotifier>().forceRefresh(1);
                    context.go(AppRoutePath.MAIN);
                  },
                  type: AppButtonType.primary,
                  size: ButtonSize.xl,
                  isFullWidth: true,
                  label: '확인',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
