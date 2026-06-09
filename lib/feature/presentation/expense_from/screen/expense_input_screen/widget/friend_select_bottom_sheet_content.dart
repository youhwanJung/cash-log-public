import 'package:cash_log_app/core/common_widget/avatar/app_avatar.dart';
import 'package:cash_log_app/core/common_widget/avatar/app_avatar_with_lavel.dart';
import 'package:cash_log_app/core/common_widget/selection/app_check_box.dart';
import 'package:cash_log_app/core/common_widget/text_input/app_text_input.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/friend_response_dto.dart';
import 'package:cash_log_app/feature/presentation/expense_from/screen/expense_input_screen/expense_input_view_model.dart';
import 'package:cash_log_app/feature/presentation/notification/skeleton/friend_list_skeleton.dart';
import 'package:flutter/material.dart' hide TextInputType;
import 'package:provider/provider.dart';
import 'package:collection/collection.dart';


class FriendSelectBottomSheetContent extends StatefulWidget {
  final ScrollController scrollController;

  const FriendSelectBottomSheetContent({
    super.key,
    required this.scrollController,
  });

  @override
  State<FriendSelectBottomSheetContent> createState() =>
      _FriendSelectBottomSheetContentState();
}

class _FriendSelectBottomSheetContentState
    extends State<FriendSelectBottomSheetContent> {

  @override
  void initState() {
    super.initState();
    widget.scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (widget.scrollController.position.pixels >=
        widget.scrollController.position.maxScrollExtent - 200) {
      context.read<ExpenseInputViewModel>().getFriendList(isLoadMore: true);
    }
  }

  @override
  void dispose() {
    widget.scrollController.removeListener(_onScroll);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    return Selector<ExpenseInputViewModel, (Set<String>, List<FriendResponseDto>, List<FriendResponseDto>, bool, bool)>(
      selector: (_, vm) => (
        vm.tempSelectedFriendUuids,
        vm.friendList?.data ?? [],
        vm.tempSelectedFriends,
        vm.isFriendPagingLoading,
        vm.isSearchLoading,
      ),
      builder: (context, data, _) {
        final (selectedUuids, friends, tempSelectedFriends, isPagingLoading, isSearchLoading) = data;

        return GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppTextInput(
                type: TextInputType.search,
                hint: '이름, 전화번호 검색',
                onChanged: (v) => context
                    .read<ExpenseInputViewModel>().onSearchChanged(v),
              ),
              SizedBox(height: AppSpacing.s8),
              if (selectedUuids.isNotEmpty)
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: selectedUuids.toList().asMap().entries.map((entry) {
                      final i = entry.key;
                      final uuid = entry.value;
                      final friend = tempSelectedFriends.firstWhereOrNull(
                            (f) => f.user.uuid == uuid,
                      );

                      if (friend == null) return const SizedBox.shrink();
                      return Padding(
                        padding: EdgeInsets.only(
                          left: i == 0 ? 0 : AppSpacing.s12,
                          top: AppSpacing.s8,
                          bottom: AppSpacing.s8,
                        ),
                        child: Column(
                          children: [
                            AppAvatar(
                              type: AppAvatarType.placeholder,
                              size: AppAvatarSize.md,
                              showDeleteButton: true,
                              imageUrl: friend.user.profileImage,
                              onDelete: () => context
                                  .read<ExpenseInputViewModel>()
                                  .toggleTempFriendSelection(uuid),
                            ),
                            Text(
                              friend.user.nickname,
                              style: AppTypography.b3Regular.copyWith(
                                color: colors.forgroundColors.neutral,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
              if (isSearchLoading)
                const FriendListSkeleton(padding: EdgeInsets.zero)
              else
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: friends.length + (isPagingLoading ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index == friends.length) {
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
                    final friend = friends[index];
                    final isSelected = selectedUuids.contains(friend.user.uuid);

                    return AppAvatarWithLabel(
                      imageUrl: friend.user.profileImage,
                      label: friend.user.nickname,
                      subText: friend.user.phoneMasked,
                      suffixWidget: isSelected
                          ? IgnorePointer(
                        child: AppCheckbox(
                          value: AppCheckboxState.selected,
                        ),
                      )
                          : null,
                      onPressed: () => context
                          .read<ExpenseInputViewModel>()
                          .toggleTempFriendSelection(friend.user.uuid),
                    );
                  },
                ),
            ],
          ),
        );
      },
    );
  }
}