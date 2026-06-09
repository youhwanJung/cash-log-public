import 'package:cash_log_app/core/common_widget/app_bar/app_bar.dart';
import 'package:cash_log_app/core/common_widget/avatar/app_avatar_with_lavel.dart';
import 'package:cash_log_app/core/common_widget/button/app_button.dart';
import 'package:cash_log_app/core/common_widget/confirm_bottom_sheet/app_confirm_bottom_sheet.dart';
import 'package:cash_log_app/core/common_widget/dialog/app_dialog.dart';
import 'package:cash_log_app/core/common_widget/icon/app_ghost_icon.dart';
import 'package:cash_log_app/core/common_widget/text_input/app_text_input.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/user_response_dto.dart';
import 'package:cash_log_app/feature/presentation/freind/screen/add_friend_screen/add_friend_view_model.dart';
import 'package:cash_log_app/feature/presentation/notification/skeleton/friend_list_skeleton.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart' hide TextInputType;
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class AddFriendScreen extends StatefulWidget {
  const AddFriendScreen({super.key});

  @override
  State<AddFriendScreen> createState() => _AddFriendScreenState();
}

class _AddFriendScreenState extends State<AddFriendScreen> {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AddFriendViewModel>().addListener(_onViewModelChanged);
      Future.delayed(const Duration(milliseconds: 300), () {
        if (mounted) {
          context.read<AddFriendViewModel>().getFriendCandidates();
        }
      });
    });
  }

  void _onViewModelChanged() {
    final vm = context.read<AddFriendViewModel>();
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
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    final searchQuery = context.select<AddFriendViewModel, String>(
      (vm) => vm.searchQuery,
    );
    final friendCandidates =
        context.select<AddFriendViewModel, List<UserResponseDto>>(
      (vm) => vm.friendCandidates,
    );
    final isCandidatesLoading = context.select<AddFriendViewModel, bool>(
      (vm) => vm.isCandidatesLoading,
    );

    final filtered = searchQuery.isEmpty
        ? friendCandidates // 전화번호부 기반 - 프론트 필터링 없이 그대로
        : friendCandidates; // 검색어 있을 땐 백엔드 결과 그대로

    return Scaffold(
      backgroundColor: colors.backgroundColors.normal,
      appBar: CommonAppBar(
        type: AppBarType.subIcon,
        centerWidget: Text(
          "친구 추가",
          style: AppTypography.h4Medium
              .copyWith(color: colors.forgroundColors.neutral),
        ),
        leadingWidget: AppGhostIcon(
          onPressed: () {
            _searchController.clear();
            context.pop();
          },
          type: AppGhostIconType.secondary,
          size: AppGhostIconSize.lg,
          isLoading: false,
          icon: FluentIcons.chevron_left_24_regular,
        ),
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        behavior: HitTestBehavior.opaque,
        child: Container(
          color: colors.backgroundColors.normal,
          width: double.infinity,
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.only(
                  top: AppSpacing.s8,
                  left: AppSpacing.s18,
                  right: AppSpacing.s18,
                ),
                child: AppTextInput(
                  controller: _searchController,
                  type: TextInputType.search,
                  hint: '이름, 전화번호 검색',
                  onChanged: (value) {
                    context.read<AddFriendViewModel>().onSearchChanged(value);
                  },
                  onSubmitted: (value) {
                    context
                        .read<AddFriendViewModel>()
                        .getFriendCandidates(value: value);
                  },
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
                            text: searchQuery.isEmpty ? '전화번호부 ' : '검색 결과 ',
                            style: AppTypography.b2Medium.copyWith(
                              color: colors.forgroundColors.neutralSubtle,
                            ),
                          ),
                          TextSpan(
                            text: '${filtered.length}',
                            style: AppTypography.b2Medium.copyWith(
                              color: colors.forgroundColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                  ],
                ),
              ),
              SizedBox(height: AppSpacing.s4),
              Expanded(
                child: isCandidatesLoading
                    ? SingleChildScrollView(child: FriendListSkeleton())
                    : friendCandidates.isEmpty && searchQuery.isEmpty
                        ? Padding(
                            padding: EdgeInsets.only(
                              left: AppSpacing.s20,
                            ),
                            child: Align(
                              alignment: Alignment.topLeft,
                              child: Text(
                                '전화번호부에 가입한 친구가 없습니다.\n이름이나 전화번호로 검색해보세요.',
                                style: AppTypography.b3Regular.copyWith(
                                  color: colors.forgroundColors.neutralSubtlest,
                                ),
                              ),
                            ),
                          )
                        : friendCandidates.isEmpty
                            ? Padding(
                                padding: const EdgeInsets.only(
                                  top: AppSpacing.s8,
                                  left: AppSpacing.s20,
                                ),
                                child: Align(
                                  alignment: Alignment.topLeft,
                                  child: Text(
                                    '검색 결과가 없습니다.',
                                    style: AppTypography.b2Medium.copyWith(
                                      color:
                                          colors.forgroundColors.neutralSubtle,
                                    ),
                                  ),
                                ),
                              )
                            : ListView.builder(
                                padding: EdgeInsets.symmetric(
                                    horizontal: AppSpacing.s20),
                                itemCount: friendCandidates.length,
                                itemBuilder: (context, index) {
                                  final friend = friendCandidates[index];
                                  return AppAvatarWithLabel(
                                    imageUrl: friend.profileImage,
                                    label: friend.nickname,
                                    subText: friend.phoneMasked,
                                    onPressed: () {},
                                    suffixWidget: AppButton(
                                      onPressed: () {
                                        if (friend.isRequested ?? false) {
                                          context
                                              .read<AddFriendViewModel>()
                                              .cancelFriendRequest(
                                                  friend.requestId);
                                        } else {
                                          context
                                              .read<AddFriendViewModel>()
                                              .sendFriendRequest(friend.uuid);
                                        }
                                      },
                                      type: (friend.isRequested ?? false)
                                          ? AppButtonType.negative
                                          : AppButtonType.tertiary,
                                      size: ButtonSize.sm,
                                      isFullWidth: false,
                                      label: (friend.isRequested ?? false)
                                          ? '요청취소'
                                          : '친구요청',
                                    ),
                                  );
                                },
                              ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
