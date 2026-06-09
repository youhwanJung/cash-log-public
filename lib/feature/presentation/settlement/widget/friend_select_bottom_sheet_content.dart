import 'package:cash_log_app/core/common_widget/avatar/app_avatar.dart';
import 'package:cash_log_app/core/common_widget/avatar/app_avatar_with_lavel.dart';
import 'package:cash_log_app/core/common_widget/selection/app_check_box.dart';
import 'package:cash_log_app/core/common_widget/text_input/app_text_input.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/feature/presentation/notification/skeleton/friend_list_skeleton.dart';
import 'package:collection/collection.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/friend_response_dto.dart';
import 'package:flutter/material.dart' hide TextInputType;

class FriendSelectBottomSheetContent extends StatefulWidget {
  final ScrollController scrollController;
  final List<FriendResponseDto> friendList;
  final List<FriendResponseDto> tempSelectedFriends;
  final Set<String> selectedUuids;
  final void Function(String uuid) onToggle;
  final void Function(String value)? onSearchChanged;
  final VoidCallback? onLoadMore;
  final bool isPagingLoading;
  final bool isSearchLoading;


  const FriendSelectBottomSheetContent({
    super.key,
    required this.friendList,
    required this.selectedUuids,
    required this.onToggle,
    required this.scrollController,
    this.onSearchChanged,
    this.onLoadMore,
    this.isPagingLoading = false,
    required this.tempSelectedFriends,
    required this.isSearchLoading,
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
      widget.onLoadMore?.call();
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

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppTextInput(
          type: TextInputType.search,
          hint: '이름, 전화번호 검색',
          onChanged: widget.onSearchChanged,
        ),
        SizedBox(height: AppSpacing.s8),
        if (widget.selectedUuids.isNotEmpty)
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: widget.selectedUuids.toList().asMap().entries.map((entry) {
                final i = entry.key;
                final uuid = entry.value;
                final friend = widget.tempSelectedFriends.firstWhereOrNull(
                      (f) => f.user.uuid == uuid,
                );

                if (friend == null) return const SizedBox.shrink(); // ← null 체크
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
                        onDelete: () => widget.onToggle(uuid),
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
        if (widget.isSearchLoading)
          const FriendListSkeleton(padding: EdgeInsets.zero)
        else
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: widget.friendList.length + (widget.isPagingLoading ? 1 : 0),
            itemBuilder: (context, index) {
              if (index == widget.friendList.length) {
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: AppSpacing.s16),
                  child: Center(
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: colors.forgroundColors.primary,
                    ),
                  ),
                );
              }
              final friend = widget.friendList[index];
              final isSelected = widget.selectedUuids.contains(friend.user.uuid);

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
                onPressed: () => widget.onToggle(friend.user.uuid),
              );
            },
          ),
      ],
    );
  }
}