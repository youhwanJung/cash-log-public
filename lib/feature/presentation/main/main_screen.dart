// main_screen.dart

import 'package:cash_log_app/core/common_widget/app_bar/app_bar.dart';
import 'package:cash_log_app/core/common_widget/button/app_link_button.dart';
import 'package:cash_log_app/core/common_widget/confirm_bottom_sheet/app_confirm_bottom_sheet.dart';
import 'package:cash_log_app/core/common_widget/divider/app_divider.dart';
import 'package:cash_log_app/core/common_widget/icon/app_ghost_icon.dart';
import 'package:cash_log_app/core/navigation/TabReselectNotifier.dart';
import 'package:cash_log_app/core/navigation/app_route_path.dart';
import 'package:cash_log_app/core/stroage/secure_stroage.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/settlement_response_dto.dart';
import 'package:cash_log_app/feature/presentation/main/main_view_model.dart';
import 'package:cash_log_app/feature/presentation/main/skeleton/main_screen_skeleton.dart';
import 'package:cash_log_app/feature/presentation/main/widget/daily_list_section.dart';
import 'package:cash_log_app/feature/presentation/main/widget/date_selection_section.dart';
import 'package:cash_log_app/feature/presentation/main/widget/consumption_summary_section.dart';
import 'package:cash_log_app/feature/presentation/main/widget/settlement_carousel.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  late TabReselectNotifier _tabReselectNotifier;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _tabReselectNotifier = context.read<TabReselectNotifier>();
      _tabReselectNotifier.addListener(_onTabReselected);
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MainViewModel>().loadAll();
      context.read<MainViewModel>().addListener(_onViewModelChanged);

    });
  }

  void _onTabReselected() async {
    if (_tabReselectNotifier.reselectedIndex == 0) {
      context.read<MainViewModel>().loadAll();
      _tabReselectNotifier.clear();
    }
  }

  void _onViewModelChanged() {
    final vm = context.read<MainViewModel>();
    if (vm.errorState != null) {
      final error = vm.errorState!;

      vm.clearErrorState();

      AppConfirmBottomSheet.show(
        context: context,
        type: AppConfirmBottomSheetType.error,
        title: error.title,
        message: error.message,
      );
    }
  }

  @override
  void dispose() {
    _tabReselectNotifier.removeListener(_onTabReselected);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;
    final isLoading = context.select<MainViewModel, bool>((vm) => vm.isLoading);
    final pendingSettlements = context.select<MainViewModel, List<SettlementResponseDto>?>(
          (vm) => vm.pendingSettlements,
    );
    final hasUnread = context.select<MainViewModel, bool?>(
            (vm) => vm.notificationList?.hasUnread ?? false
    );

    return Scaffold(
      backgroundColor: colors.backgroundColors.neutral,
      appBar: CommonAppBar(
        backgroundColor: colors.backgroundColors.neutral,
        type: AppBarType.mainLogo,
        onLogoTap: () async {
          context.read<MainViewModel>().triggerTestError();
        },
        trailingWidgets: [
          AppGhostIcon(
            onPressed: () => context.push(AppRoutePath.NOTIFICATION).then((_) {
              context.read<MainViewModel>().getNotificationList();
            }),
            type: AppGhostIconType.secondary,
            size: AppGhostIconSize.lg,
            isLoading: false,
            showBadge: hasUnread ?? true,
            icon: FluentIcons.alert_24_regular,
          ),
          AppGhostIcon(
            onPressed: () => context.push(AppRoutePath.MY_MENU),
            type: AppGhostIconType.secondary,
            size: AppGhostIconSize.lg,
            isLoading: false,
            icon: FluentIcons.navigation_24_regular,
          ),
        ],
      ),
      body: isLoading
          ? const MainScreenSkeleton()
          : CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ConsumptionSummarySection(),
                SettlementCarousel(items: pendingSettlements ?? []),
                SizedBox(height: AppSpacing.s20),
                AppDivider(
                  height: 8,
                  direction: DividerDirection.horizontal,
                  type: DividerType.section,
                ),
                DateSelectionSection(),
                AppDivider(
                  height: 1,
                  direction: DividerDirection.horizontal,
                  type: DividerType.strong,
                ),
                DailyListSection(),
              ],
            ),
          ),
          SliverFillRemaining(
            hasScrollBody: false,
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      AppLinkButton(
                        onPressed: () {
                          context.push(AppRoutePath.TERMS);
                        },
                        label: "서비스 이용약관",
                        underline: false,
                      ),
                      SizedBox(width: AppSpacing.s12),
                      AppDivider(
                        height: 12,
                        direction: DividerDirection.vertical,
                        type: DividerType.strong,
                      ),
                      SizedBox(width: AppSpacing.s12),
                      AppLinkButton(
                        onPressed: () {
                          context.push(AppRoutePath.PRIVACY);
                        },
                        label: "개인정보 처리방침",
                        underline: false,
                      ),
                    ],
                  ),
                  SizedBox(height: AppSpacing.s20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}