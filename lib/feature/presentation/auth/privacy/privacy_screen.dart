// notification_screen.dart

import 'package:cash_log_app/core/common_widget/app_bar/app_bar.dart';
import 'package:cash_log_app/core/common_widget/avatar/app_avatar_with_lavel.dart';
import 'package:cash_log_app/core/common_widget/button/app_button.dart';
import 'package:cash_log_app/core/common_widget/button/app_link_button.dart';
import 'package:cash_log_app/core/common_widget/dialog/app_dialog.dart';
import 'package:cash_log_app/core/common_widget/divider/app_divider.dart';
import 'package:cash_log_app/core/common_widget/icon/app_ghost_icon.dart';
import 'package:cash_log_app/core/common_widget/list/app_list_item.dart';
import 'package:cash_log_app/core/navigation/app_route_path.dart';
import 'package:cash_log_app/core/stroage/secure_stroage.dart';
import 'package:cash_log_app/core/theme/app_icon_size.dart';
import 'package:cash_log_app/core/theme/app_radius.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/feature/presentation/my_menu/my_menu_view_model.dart';
import 'package:cash_log_app/feature/presentation/my_menu/skeleton/my_menu_avatar_skeleton.dart';
import 'package:cash_log_app/feature/presentation/online_status_view_model.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class PrivacyScreen extends StatefulWidget {
  const PrivacyScreen({super.key});

  @override
  State<PrivacyScreen> createState() => _PrivacyScreenState();
}

class _PrivacyScreenState extends State<PrivacyScreen> {

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    return Scaffold(
      backgroundColor: colors.backgroundColors.neutral,
      appBar: CommonAppBar(
        backgroundColor: colors.backgroundColors.neutral,
        type: AppBarType.subIcon,
        centerWidget: Text(
          "개인정보 처리방침",
          style: AppTypography.h4Medium
              .copyWith(color: colors.forgroundColors.neutral),
        ),
        leadingWidget: AppGhostIcon(
          onPressed: () => context.pop(),
          type: AppGhostIconType.secondary,
          size: AppGhostIconSize.lg,
          isLoading: false,
          icon: FluentIcons.chevron_left_24_regular,
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
                child: Container(
                  padding: EdgeInsets.only(
                      top: AppSpacing.s8,
                      left: AppSpacing.s20,
                      right: AppSpacing.s20,
                      bottom: AppSpacing.s20
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _section(
                        title: '1. 목적 (Article 1)',
                        content:
                        '이 약관의 가장 첫 부분으로, 서비스의 정의와 운영 목적을 명시합니다.\n\n'
                            '예시: "본 약관은 회사명이 제공하는 [서비스명] 및 관련 제반 서비스의 이용과 관련하여 '
                            '회사와 회원과의 권리, 의무 및 책임사항 등을 규정함을 목적으로 합니다."',
                        colors: colors,
                      ),

                      _section(
                        title: '2. 용어의 정의 (Article 2)',
                        content:
                        '약관에서 사용하는 주요 용어(회원, 아이디, 게시물 등)를 명확히 합니다.\n\n'
                            '회원: 회사와 이용계약을 체결하고 아이디를 부여받은 자.\n'
                            '콘텐츠: 회사가 서비스 상에 게시한 텍스트, 이미지, 영상 등.',
                        colors: colors,
                      ),

                      _section(
                        title: '3. 약관의 게시와 개정 (Article 3)',
                        content:
                        '약관을 어디에 게시하는지, 그리고 약관이 변경될 때 어떻게 공지하는지 설명합니다.\n\n'
                            '예시: "회사는 약관이 변경될 경우 적용일자 및 개정사유를 명시하여 현행약관과 함께 '
                            '서비스 초기화면에 그 적용일자 7일 이전부터 공지합니다.\n'
                            '(이용자에게 불리한 변경은 30일 전 공지)"',
                        colors: colors,
                      ),

                      _section(
                        title: '4. 서비스의 제공 및 변경 (Article 4)',
                        content:
                        '제공하는 서비스의 종류와 중단될 수 있는 사유(점검, 천재지변 등)를 설명합니다.',
                        colors: colors,
                      ),

                      _section(
                        title: '5. 이용자의 의무 (Article 5)',
                        content:
                        '이용자가 해서는 안 될 행동을 규정합니다.\n\n'
                            '- 타인의 정보 도용\n'
                            '- 회사가 게시한 정보의 변경\n'
                            '- 회사가 정한 정보 이외의 정보(컴퓨터 프로그램 등)의 송신 또는 게시\n'
                            '- 회사 및 제3자의 저작권 등 지적재산권 침해',
                        colors: colors,
                      ),

                      _section(
                        title: '6. 계약 해지 및 이용 제한 (Article 6)',
                        content:
                        '회원이 탈퇴하거나, 운영자가 서비스 이용을 정지시킬 수 있는 조건을 명시합니다.',
                        colors: colors,
                      ),

                      SizedBox(height: AppSpacing.s20),
                    ],
                  ),
                )
            ),
          ),
        ],
      ),
    );
  }

  Widget _section({
    required String title,
    required String content,
    required AppColorScheme colors,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.s16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTypography.b2Regular.copyWith(
              color: colors.forgroundColors.neutralSubtler,
            ),
          ),
          SizedBox(height: AppSpacing.s6),
          Text(
            content,
            style: AppTypography.b2Regular.copyWith(
              color: colors.forgroundColors.neutralSubtler,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
