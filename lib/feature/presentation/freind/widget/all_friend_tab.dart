import 'package:cash_log_app/core/common_widget/avatar/app_avatar_with_lavel.dart';
import 'package:cash_log_app/core/common_widget/button/app_button.dart';
import 'package:cash_log_app/core/common_widget/confirm_bottom_sheet/app_confirm_bottom_sheet.dart';
import 'package:cash_log_app/core/common_widget/drop_down_menu/app_drop_down_menu.dart';
import 'package:cash_log_app/core/common_widget/select_box/app_ghost_select_box.dart';
import 'package:cash_log_app/core/common_widget/text_input/app_text_input.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/friend_response_dto.dart';
import 'package:cash_log_app/feature/presentation/freind/screen/friend_screen/friend_view_model.dart';
import 'package:cash_log_app/feature/presentation/notification/skeleton/friend_list_skeleton.dart';
import 'package:flutter/material.dart' hide TextInputType;
import 'package:provider/provider.dart';

class AllFriendsTab extends StatefulWidget {
  const AllFriendsTab({super.key});

  @override
  State<AllFriendsTab> createState() => _AllFriendsTabState();
}

class _AllFriendsTabState extends State<AllFriendsTab> {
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
      context.read<FriendViewModel>().getFriendList(isLoadMore: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    final friendAmount = context.select<FriendViewModel, int>(
          (vm) => vm.friendList?.totalElements ?? 0,
    );
    final friendList = context.select<FriendViewModel, List<FriendResponseDto>>(
          (vm) => vm.sortedFriendList,
    );
    final isFriendFilterOpen = context.select<FriendViewModel, bool>(
          (vm) => vm.isFriendFilterOpen,
    );
    final selectedSortType = context.select<FriendViewModel, FriendSortType>(
          (vm) => vm.selectedSortType,
    );
    final isPagingLoading = context.select<FriendViewModel, bool>(
          (vm) => vm.isPagingLoading,
    );
    final isFriendLoading = context.select<FriendViewModel, bool>(
          (vm) => vm.isFriendLoading,
    );
    final searchQuery = context.select<FriendViewModel, String>(
          (vm) => vm.searchQuery,
    );
    final isSearchLoading = context.select<FriendViewModel, bool>(
          (vm) => vm.isSearchLoading,
    );
    final searchFriendList = context.select<FriendViewModel, List<FriendResponseDto>>(
          (vm) => vm.searchFriendList?.data ?? [],
    );

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        if (isFriendFilterOpen) {
          context.read<FriendViewModel>().toggleFriendFilter();
        }
      },
      behavior: HitTestBehavior.opaque,
      child: Container(
        color: colors.backgroundColors.normal,
        width: double.infinity,
        child: Stack(
          children: [
            Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(
                    top: AppSpacing.s8,
                    left: AppSpacing.s18,
                    right: AppSpacing.s18,
                  ),
                  child: AppTextInput(
                    type: TextInputType.search,
                    hint: '이름, 전화번호 검색',
                    onChanged: (v) => context.read<FriendViewModel>().onSearchChanged(v),
                  ),
                ),
                SizedBox(height: AppSpacing.s12),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppSpacing.s20),
                  child: Row(
                    children: [
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: '친구 ',
                              style: AppTypography.b2Medium.copyWith(
                                color: colors.forgroundColors.neutralSubtle,
                              ),
                            ),
                            TextSpan(
                              text: '$friendAmount',
                              style: AppTypography.b2Medium.copyWith(
                                color: colors.forgroundColors.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      AppGhostSelectBox(
                        label: selectedSortType.label,
                        isOpen: isFriendFilterOpen,
                        onPressed: () =>
                            context.read<FriendViewModel>().toggleFriendFilter(),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: AppSpacing.s4),

                // ── 핵심 분기 ──
                if (isSearchLoading) ...[
                  // 1. 검색 중 → 스켈레톤
                  const Expanded(child: SingleChildScrollView(child: FriendListSkeleton(),)),
                ] else if (searchQuery.isNotEmpty) ...[
                  // 2. 검색 완료
                  if (searchFriendList.isEmpty)
                  // 2-1. 결과 없음
                    Padding(
                      padding: const EdgeInsets.only(
                        top: AppSpacing.s8,
                        left: AppSpacing.s20,
                      ),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          '검색 결과가 없습니다.',
                          style: AppTypography.b2Medium.copyWith(
                            color: colors.forgroundColors.neutralSubtle,
                          ),
                        ),
                      ),
                    )
                  else
                  // 2-2. 결과 있음
                    Expanded(
                      child: ListView.builder(
                        padding: EdgeInsets.symmetric(horizontal: AppSpacing.s20),
                        itemCount: searchFriendList.length,
                        itemBuilder: (context, index) {
                          final friend = searchFriendList[index];
                          return AppAvatarWithLabel(
                            imageUrl: friend.user.profileImage,
                            isOnline: friend.user.isOnline,
                            label: friend.user.nickname,
                            subText: friend.user.phoneMasked,
                            onPressed: () {},
                            suffixWidget: AppButton(
                              onPressed: () {
                                final rootContext = Navigator.of(context, rootNavigator: true).context;
                                AppConfirmBottomSheet.show(
                                    context: rootContext,
                                    type: AppConfirmBottomSheetType.warning,
                                    title: "친구 삭제",
                                    message: "삭제하면 상대방의 소식을 받을 수 없으며, 다시 친구를 맺으려면\n새로 신청해야 합니다.",
                                    onConfirm: () {
                                      context.read<FriendViewModel>().deleteFriend(friend.id);
                                    }
                                );
                              },
                              type: AppButtonType.negative,
                              size: ButtonSize.sm,
                              isFullWidth: false,
                              label: '삭제',
                            ),
                          );
                        },
                      ),
                    ),
                ] else if (isFriendLoading) ...[
                  // 3. 전체 친구 로딩 중 → 스켈레톤
                  const Expanded(child: SingleChildScrollView(child: FriendListSkeleton(),)),
                ] else if (friendList.isEmpty) ...[
                  // 4. 친구 없음
                  Expanded(
                    child: Center(
                      child: Text(
                        '지금 바로 친구를 추가해보세요.',
                        style: AppTypography.b3Regular.copyWith(
                          color: colors.forgroundColors.neutralSubtlest,
                        ),
                      ),
                    ),
                  ),
                ] else ...[
                  // 5. 전체 친구 리스트
                  Expanded(
                    child: ListView.builder(
                      controller: _scrollController,
                      padding: EdgeInsets.symmetric(horizontal: AppSpacing.s20),
                      itemCount: friendList.length + (isPagingLoading ? 1 : 0),
                      itemBuilder: (context, index) {
                        if (index == friendList.length) {
                          return Padding(
                            padding: EdgeInsets.symmetric(vertical: AppSpacing.s16),
                            child: Center(
                              child: SizedBox(
                                width: 15,
                                height: 15,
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
                          isOnline: friend.user.isOnline,
                          label: friend.user.nickname,
                          subText: friend.user.phoneMasked,
                          onPressed: () {},
                          suffixWidget: AppButton(
                            onPressed: () {
                              final rootContext = Navigator.of(context, rootNavigator: true).context;
                              AppConfirmBottomSheet.show(
                                  context: rootContext,
                                  type: AppConfirmBottomSheetType.warning,
                                  title: "친구 삭제",
                                  message: "삭제하면 상대방의 소식을 받을 수 없으며, 다시 친구를 맺으려면\n새로 신청해야 합니다.",
                                  onConfirm: () {
                                    context.read<FriendViewModel>().deleteFriend(friend.id);
                                  }
                              );
                            },
                            type: AppButtonType.negative,
                            size: ButtonSize.sm,
                            isFullWidth: false,
                            label: '삭제',
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ],
            ),

            // 드롭다운 — 항상 최상단 레이어
            if (isFriendFilterOpen)
              Positioned(
                top: AppSpacing.s8 + 48 + AppSpacing.s12 + 28,
                right: AppSpacing.s20,
                child: AppDropdownMenu<FriendSortType>(
                  selectedValue: selectedSortType,
                  items: const [
                    AppDropdownItem(value: FriendSortType.nickname, label: '이름순'),
                    AppDropdownItem(value: FriendSortType.createdAt, label: '최신순'),
                  ],
                  onSelected: (value) {
                    context.read<FriendViewModel>().selectSortType(value);
                    context.read<FriendViewModel>().toggleFriendFilter();
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}