import 'package:cash_log_app/core/common_widget/app_bar/app_bar.dart';
import 'package:cash_log_app/core/common_widget/confirm_bottom_sheet/app_confirm_bottom_sheet.dart';
import 'package:cash_log_app/core/common_widget/dialog/app_dialog.dart';
import 'package:cash_log_app/core/common_widget/icon/app_ghost_icon.dart';
import 'package:cash_log_app/core/navigation/app_route_path.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/feature/presentation/freind/screen/friend_screen/friend_view_model.dart';
import 'package:cash_log_app/feature/presentation/freind/widget/all_friend_tab.dart';
import 'package:cash_log_app/feature/presentation/freind/widget/received_requests_tab.dart';
import 'package:cash_log_app/feature/presentation/freind/widget/send_requests_tab.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class FriendScreen extends StatefulWidget {
  const FriendScreen({super.key});

  @override
  State<FriendScreen> createState() => _FriendScreenState();
}

class _FriendScreenState extends State<FriendScreen> {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<FriendViewModel>().addListener(_onViewModelChanged);

      final vm = context.read<FriendViewModel>();
      vm.getFriendList();
      vm.getFriendResponsesList();
      vm.getFriendRequestList();
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _onViewModelChanged() {
    final vm = context.read<FriendViewModel>();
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
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;
    final selectedTabIndex = context.select<FriendViewModel, int>(
          (vm) => vm.selectedTabIndex,
    );

    final hasUnreadResponses = context.select<FriendViewModel, bool>(
        (vm) => vm.hasUnreadResponses
    );

    return Scaffold(
      backgroundColor: colors.backgroundColors.normal,
      appBar: CommonAppBar(
        type: AppBarType.textTab,
        tabLabels: ['전체', '보낸 요청', '받은 요청'],
        tabBadges: [false, false, hasUnreadResponses],
        selectedTabIndex: selectedTabIndex,
        onTabChanged: (index) {
          context.read<FriendViewModel>().changeTab(index);
        },
        trailingWidgets: [
          AppGhostIcon(
            onPressed: () async {
              await context.push(AppRoutePath.ADD_FRIEND);
              if (mounted) {
                final vm = context.read<FriendViewModel>();
                vm.getFriendList();
                vm.getFriendResponsesList();
                vm.getFriendRequestList();
              }
            },
            type: AppGhostIconType.secondary,
            size: AppGhostIconSize.lg,
            isLoading: false,
            icon: FluentIcons.add_24_regular,
          ),
        ],
      ),
      body: _buildBody(selectedTabIndex),
    );
  }

  Widget _buildBody(int index) {
    switch (index) {
      case 0:
        return const AllFriendsTab();
      case 1:
        return const SentRequestsTab();
      case 2:
        return const ReceivedRequestsTab();
      default:
        return const SizedBox.shrink();
    }
  }
}