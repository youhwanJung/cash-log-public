// sent_requests_tab.dart

import 'package:cash_log_app/core/common_widget/avatar/app_avatar_with_lavel.dart';
import 'package:cash_log_app/core/common_widget/button/app_button.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/friend_response_dto.dart';
import 'package:cash_log_app/feature/presentation/freind/screen/friend_screen/friend_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SentRequestsTab extends StatefulWidget {
  const SentRequestsTab({super.key});

  @override
  State<SentRequestsTab> createState() => _SentRequestsTabState();
}

class _SentRequestsTabState extends State<SentRequestsTab> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      context.read<FriendViewModel>().getFriendRequestList(isLoadMore: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    final friendList = context.select<FriendViewModel, List<FriendResponseDto>>(
          (vm) => vm.requestFriendList?.data ?? [],
    );

    final isRequestPagingLoading = context.select<FriendViewModel, bool>(
          (vm) => vm.isRequestPagingLoading,
    );

    return Container(
      color: colors.backgroundColors.normal,
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(
              top: AppSpacing.s8,
              left: AppSpacing.s20,
              right: AppSpacing.s20,
            ),
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: '요청 ',
                    style: AppTypography.b2Medium.copyWith(
                      color: colors.forgroundColors.neutralSubtle,
                    ),
                  ),
                  TextSpan(
                    text: '${friendList.length}',
                    style: AppTypography.b2Medium.copyWith(
                      color: colors.forgroundColors.primary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: AppSpacing.s4),
          friendList.isEmpty
              ? Expanded(
            child: Center(
              child: Text(
                '보내신 친구 요청이 없어요.',
                style: AppTypography.b3Regular.copyWith(
                  color: colors.forgroundColors.neutralSubtlest,
                ),
              ),
            ),
          )
              : Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.s20),
              itemCount: friendList.length + (isRequestPagingLoading ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == friendList.length) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: AppSpacing.s16),
                    child: Center(
                      child: SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: colors.forgroundColors.primary,
                        ),
                      ),
                    ),
                  );
                }
                final friend = friendList[index];
                return AppAvatarWithLabel(
                  imageUrl: friend.user.profileImage,
                  label: friend.user.nickname,
                  subText: friend.user.phoneMasked,
                  onPressed: () {},
                  suffixWidget: AppButton(
                    onPressed: () {
                      context.read<FriendViewModel>().cancelFriendRequest(friend.id);
                    },
                    type: AppButtonType.tertiary,
                    size: ButtonSize.sm,
                    isFullWidth: false,
                    label: '요청 삭제',
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
