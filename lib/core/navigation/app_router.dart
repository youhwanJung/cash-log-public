import 'dart:io';
import 'package:cash_log_app/core/di/di_setup.dart';

import 'package:cash_log_app/core/navigation/scaffold_with_nav_bar.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/announcement_detail_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/create_settlement_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/find_email_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/saved_inquiry_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/settlement_response_dto.dart';
import 'package:cash_log_app/feature/domain/model/create_settlement.dart';
import 'package:cash_log_app/feature/domain/model/modify_settlement.dart';
import 'package:cash_log_app/feature/domain/model/signup_status.dart';
import 'package:cash_log_app/feature/presentation/announcement/screen/announcement_detail_screen.dart';
import 'package:cash_log_app/feature/presentation/announcement/screen/announcement_screen.dart';
import 'package:cash_log_app/feature/presentation/announcement/announcement_view_model.dart';
import 'package:cash_log_app/feature/presentation/auth/login/login_screen.dart';
import 'package:cash_log_app/feature/presentation/auth/login/login_view_model.dart';
import 'package:cash_log_app/feature/presentation/auth/privacy/privacy_screen.dart';
import 'package:cash_log_app/feature/presentation/auth/search_email/search_email_confirm_screen.dart';
import 'package:cash_log_app/feature/presentation/auth/search_email/search_email_phone_screen.dart';
import 'package:cash_log_app/feature/presentation/auth/search_password/search_password_confirm_screen.dart';
import 'package:cash_log_app/feature/presentation/auth/search_password/search_password_email_screen.dart';
import 'package:cash_log_app/feature/presentation/auth/search_password/search_password_password_screen.dart';
import 'package:cash_log_app/feature/presentation/auth/search_password/search_password_phone_screen.dart';
import 'package:cash_log_app/feature/presentation/auth/signout/signout_screen.dart';
import 'package:cash_log_app/feature/presentation/auth/signout/signout_view_model.dart';
import 'package:cash_log_app/feature/presentation/auth/signup/signup_email_screen.dart';
import 'package:cash_log_app/feature/presentation/auth/signup/signup_nick_name_screen.dart';
import 'package:cash_log_app/feature/presentation/auth/signup/signup_password_screen.dart';
import 'package:cash_log_app/feature/presentation/auth/signup/signup_phone_screen.dart';
import 'package:cash_log_app/feature/presentation/auth/signup/signup_terms_screen.dart';
import 'package:cash_log_app/feature/presentation/auth/signup/signup_view_model.dart';
import 'package:cash_log_app/feature/presentation/auth/signup/signup_wellcome_screen.dart';
import 'package:cash_log_app/feature/presentation/auth/terms/terms_screen.dart';
import 'package:cash_log_app/feature/presentation/edit_my_info/edit_my_info_screen.dart';
import 'package:cash_log_app/feature/presentation/edit_my_info/edit_my_info_view_model.dart';
import 'package:cash_log_app/feature/presentation/expense/expense_screen.dart';
import 'package:cash_log_app/feature/presentation/expense/expense_view_model.dart';
import 'package:cash_log_app/feature/presentation/expense_from/screen/expense_confirm_screen/expense_confirm_screen.dart';
import 'package:cash_log_app/feature/presentation/expense_from/screen/expense_confirm_screen/expense_confirm_view_model.dart';
import 'package:cash_log_app/feature/presentation/expense_from/screen/expense_from_screen/expense_from_screen.dart';
import 'package:cash_log_app/feature/presentation/expense_from/screen/expense_from_screen/expense_from_view_model.dart';
import 'package:cash_log_app/feature/presentation/expense_from/screen/expense_input_screen/expense_input_screen.dart';
import 'package:cash_log_app/feature/presentation/expense_from/screen/expense_input_screen/expense_input_view_model.dart';
import 'package:cash_log_app/feature/presentation/expense_from/screen/image_crop_screen/image_crop_screen.dart';
import 'package:cash_log_app/feature/presentation/expense_from/screen/image_crop_screen/image_crop_view_model.dart';
import 'package:cash_log_app/feature/presentation/expense_from/screen/settlement_complete_screen/settlement_complete_screen.dart';
import 'package:cash_log_app/feature/presentation/freind/screen/add_friend_screen/add_friend_screen.dart';
import 'package:cash_log_app/feature/presentation/freind/screen/add_friend_screen/add_friend_view_model.dart';
import 'package:cash_log_app/feature/presentation/freind/screen/friend_screen/friend_screen.dart';
import 'package:cash_log_app/feature/presentation/freind/screen/friend_screen/friend_view_model.dart';
import 'package:cash_log_app/feature/presentation/inquiry/inquiry_view_model.dart';
import 'package:cash_log_app/feature/presentation/inquiry/screen/inquiry_detail_screen.dart';
import 'package:cash_log_app/feature/presentation/inquiry/screen/inquiry_edit_screen.dart';
import 'package:cash_log_app/feature/presentation/inquiry/screen/inquiry_from_screen.dart';
import 'package:cash_log_app/feature/presentation/inquiry/screen/inquiry_input_screen.dart';
import 'package:cash_log_app/feature/presentation/inquiry/screen/inquiry_list_screen.dart';
import 'package:cash_log_app/feature/presentation/main/main_screen.dart';
import 'package:cash_log_app/feature/presentation/main/main_view_model.dart';
import 'package:cash_log_app/feature/presentation/my_menu/my_menu_screen.dart';
import 'package:cash_log_app/feature/presentation/my_menu/my_menu_view_model.dart';
import 'package:cash_log_app/feature/presentation/notification/notification_screen.dart';
import 'package:cash_log_app/feature/presentation/notification/notification_view_model.dart';
import 'package:cash_log_app/feature/presentation/settlement/screen/settlement_detail_screen/settlement_detail_screen.dart';
import 'package:cash_log_app/feature/presentation/settlement/screen/settlement_detail_screen/settlement_detail_view_model.dart';
import 'package:cash_log_app/feature/presentation/settlement/screen/settlement_edit_screen/settlement_edit_screen.dart';
import 'package:cash_log_app/feature/presentation/settlement/screen/settlement_edit_screen/settlement_edit_view_model.dart';
import 'package:cash_log_app/feature/presentation/settlement/screen/settlement_modify_confirm_screen/settlement_modify_confirm_screen.dart';
import 'package:cash_log_app/feature/presentation/settlement/screen/settlement_modify_confirm_screen/settlement_modify_confirm_view_model.dart';
import 'package:cash_log_app/feature/presentation/settlement/screen/settlement_screen/settlement_screen.dart';
import 'package:cash_log_app/feature/presentation/settlement/screen/settlement_screen/settlement_view_model.dart';
import 'package:cash_log_app/feature/presentation/settlement/screen/settlement_search_screen/settlement_search_screen.dart';
import 'package:cash_log_app/feature/presentation/settlement/screen/settlement_search_screen/settlement_search_view_model.dart';
import 'package:cash_log_app/feature/presentation/splash/splash_screen.dart';
import 'package:cash_log_app/feature/presentation/splash/splash_view_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'app_route_path.dart';


class AppRouter {
  static final navigatorKey = GlobalKey<NavigatorState>();

  static final GoRouter router = GoRouter(
      navigatorKey: navigatorKey,
      initialLocation: AppRoutePath.SPLASH,
      routes: [
        GoRoute(
            path: AppRoutePath.SPLASH,
            pageBuilder: (context, state) => CustomTransitionPage(
                key: state.pageKey,
                child: ChangeNotifierProvider(
                  create: (context) => getIt<SplashViewModel>(),
                  child: const SplashScreen(),
                ),
                transitionsBuilder: (context, animation, secondaryAnimation, child) {
                  return child;
                }
            )
        ),
        GoRoute(
          path: AppRoutePath.LOGIN,
          pageBuilder: (context, state) => CustomTransitionPage(
            key: state.pageKey,
            child: ChangeNotifierProvider(
              create: (context) => getIt<LoginViewModel>(),
              child: const LoginScreen(),
            ),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return child;
            },
          ),
        ),

        ShellRoute(
          builder: (context, state, child) {
            return ChangeNotifierProvider(
              create: (_) => getIt<SignupViewModel>(),
              child: child,
            );
          },
          routes: [
            GoRoute(
              path: AppRoutePath.SIGNUP_TERMS,
              pageBuilder: (context, state) {
                final signupStatus = state.extra as SignupStatus;
                return CustomTransitionPage(
                  child: SignupTermsScreen(signupStatus: signupStatus,),
                  transitionDuration: const Duration(milliseconds: 300),
                  transitionsBuilder: (context, animation, secondaryAnimation, child) {
                    final slide = Tween<Offset>(
                      begin: const Offset(1.0, 0.0),
                      end: Offset.zero,
                    ).animate(CurvedAnimation(
                      parent: animation,
                      curve: Curves.easeOutCubic,
                    ));
                    return SlideTransition(position: slide, child: child);
                  },
                );
              }
            ),
            GoRoute(
              path: AppRoutePath.SIGNUP_PHONE,
              pageBuilder: (context, state) {
                final signupStatus = state.extra as SignupStatus;
                return CustomTransitionPage(
                  child: SignupPhoneScreen(signupStatus: signupStatus,),
                  transitionDuration: const Duration(milliseconds: 300),
                  transitionsBuilder: (context, animation, secondaryAnimation, child) {
                    final slide = Tween<Offset>(
                      begin: const Offset(1.0, 0.0),
                      end: Offset.zero,
                    ).animate(CurvedAnimation(
                      parent: animation,
                      curve: Curves.easeOutCubic,
                    ));
                    return SlideTransition(position: slide, child: child);
                  },
                );
              }
            ),
            GoRoute(
              path: AppRoutePath.SIGNUP_EMAIL,
              pageBuilder: (context, state) {
                final signupStatus = state.extra as SignupStatus;
                return CustomTransitionPage(
                  child: SignupEmailScreen(signupStatus: signupStatus,),
                  transitionDuration: const Duration(milliseconds: 300),
                  transitionsBuilder: (context, animation, secondaryAnimation, child) {
                    final slide = Tween<Offset>(
                      begin: const Offset(1.0, 0.0),
                      end: Offset.zero,
                    ).animate(CurvedAnimation(
                      parent: animation,
                      curve: Curves.easeOutCubic,
                    ));
                    return SlideTransition(position: slide, child: child);
                  },
                );
              }
            ),
            GoRoute(
              path: AppRoutePath.SIGNUP_PASSWORD,
              pageBuilder: (context, state) {
                final signupStatus = state.extra as SignupStatus;
                return CustomTransitionPage(
                  child: SignupPasswordScreen(signupStatus: signupStatus,),
                  transitionDuration: const Duration(milliseconds: 300),
                  transitionsBuilder: (context, animation, secondaryAnimation, child) {
                    final slide = Tween<Offset>(
                      begin: const Offset(1.0, 0.0),
                      end: Offset.zero,
                    ).animate(CurvedAnimation(
                      parent: animation,
                      curve: Curves.easeOutCubic,
                    ));
                    return SlideTransition(position: slide, child: child);
                  },
                );
              }
            ),
            GoRoute(
              path: AppRoutePath.SIGNUP_NICKNAME,
              pageBuilder: (context, state) {
                final signupStatus = state.extra as SignupStatus;
                return CustomTransitionPage(
                  child: SignupNickNameScreen(signupStatus: signupStatus,),
                  transitionDuration: const Duration(milliseconds: 300),
                  transitionsBuilder: (context, animation, secondaryAnimation, child) {
                    final slide = Tween<Offset>(
                      begin: const Offset(1.0, 0.0),
                      end: Offset.zero,
                    ).animate(CurvedAnimation(
                      parent: animation,
                      curve: Curves.easeOutCubic,
                    ));
                    return SlideTransition(position: slide, child: child);
                  },
                );
              }
            ),
            GoRoute(
              path: AppRoutePath.SIGNUP_WELLCOME,
              pageBuilder: (context, state) {
                final signupStatus = state.extra as SignupStatus;
                return CustomTransitionPage(
                  child: SignupWellcomeScreen(signupStatus: signupStatus,),
                  transitionDuration: const Duration(milliseconds: 300),
                  transitionsBuilder: (context, animation, secondaryAnimation, child) {
                    final slide = Tween<Offset>(
                      begin: const Offset(1.0, 0.0),
                      end: Offset.zero,
                    ).animate(CurvedAnimation(
                      parent: animation,
                      curve: Curves.easeOutCubic,
                    ));
                    return SlideTransition(position: slide, child: child);
                  },
                );
              }
            ),
            GoRoute(
              path: AppRoutePath.SEARCH_EMAIL_PHONE,
              pageBuilder: (context, state) => CustomTransitionPage(
                child: const SearchEmailPhoneScreen(),
                transitionDuration: const Duration(milliseconds: 300),
                transitionsBuilder: (context, animation, secondaryAnimation, child) {
                  final slide = Tween<Offset>(
                    begin: const Offset(1.0, 0.0),
                    end: Offset.zero,
                  ).animate(CurvedAnimation(
                    parent: animation,
                    curve: Curves.easeOutCubic,
                  ));
                  return SlideTransition(position: slide, child: child);
                },
              ),
            ),
            GoRoute(
              path: AppRoutePath.SEARCH_EMAIL_CONFIRM,
              pageBuilder: (context, state) {
                final dto = state.extra as FindEmailResponseDto;
                return CustomTransitionPage(
                  child: SearchEmailConfirmScreen(dto: dto,),
                  transitionDuration: const Duration(milliseconds: 300),
                  transitionsBuilder: (context, animation, secondaryAnimation, child) {
                    final slide = Tween<Offset>(
                      begin: const Offset(1.0, 0.0),
                      end: Offset.zero,
                    ).animate(CurvedAnimation(
                      parent: animation,
                      curve: Curves.easeOutCubic,
                    ));
                    return SlideTransition(position: slide, child: child);
                  },
                );
              }
            ),
            GoRoute(
              path: AppRoutePath.SEARCH_PASSWORD_EMAIL_SCREEN,
              pageBuilder: (context, state) => CustomTransitionPage(
                child: const SearchPasswordEmailScreen(),
                transitionDuration: const Duration(milliseconds: 300),
                transitionsBuilder: (context, animation, secondaryAnimation, child) {
                  final slide = Tween<Offset>(
                    begin: const Offset(1.0, 0.0),
                    end: Offset.zero,
                  ).animate(CurvedAnimation(
                    parent: animation,
                    curve: Curves.easeOutCubic,
                  ));
                  return SlideTransition(position: slide, child: child);
                },
              ),
            ),
            GoRoute(
              path: AppRoutePath.SEARCH_PASSWORD_PHONE_SCREEN,
              pageBuilder: (context, state) => CustomTransitionPage(
                child: const SearchPasswordPhoneScreen(),
                transitionDuration: const Duration(milliseconds: 300),
                transitionsBuilder: (context, animation, secondaryAnimation, child) {
                  final slide = Tween<Offset>(
                    begin: const Offset(1.0, 0.0),
                    end: Offset.zero,
                  ).animate(CurvedAnimation(
                    parent: animation,
                    curve: Curves.easeOutCubic,
                  ));
                  return SlideTransition(position: slide, child: child);
                },
              ),
            ),
            GoRoute(
              path: AppRoutePath.SEARCH_PASSWORD_PASSWORD_SCREEN,
              pageBuilder: (context, state) => CustomTransitionPage(
                child: const SearchPasswordPasswordScreen(),
                transitionDuration: const Duration(milliseconds: 300),
                transitionsBuilder: (context, animation, secondaryAnimation, child) {
                  final slide = Tween<Offset>(
                    begin: const Offset(1.0, 0.0),
                    end: Offset.zero,
                  ).animate(CurvedAnimation(
                    parent: animation,
                    curve: Curves.easeOutCubic,
                  ));
                  return SlideTransition(position: slide, child: child);
                },
              ),
            ),
            GoRoute(
              path: AppRoutePath.SEARCH_PASSWORD_CONFIRM_SCREEN,
              pageBuilder: (context, state) => CustomTransitionPage(
                child: const SearchPasswordConfirmScreen(),
                transitionDuration: const Duration(milliseconds: 300),
                transitionsBuilder: (context, animation, secondaryAnimation, child) {
                  final slide = Tween<Offset>(
                    begin: const Offset(1.0, 0.0),
                    end: Offset.zero,
                  ).animate(CurvedAnimation(
                    parent: animation,
                    curve: Curves.easeOutCubic,
                  ));
                  return SlideTransition(position: slide, child: child);
                },
              ),
            ),
            GoRoute(
              path: AppRoutePath.ADD_FRIEND,
              builder: (context, state) => ChangeNotifierProvider(
                create: (_) => getIt<AddFriendViewModel>(),
                child: const AddFriendScreen(),
              ),
            ),

            GoRoute(
              path: AppRoutePath.EXPENSE_FROM,
              builder: (context, state) => ChangeNotifierProvider(
                create: (_) => getIt<ExpenseFromViewModel>(),
                child: const ExpenseFromScreen(),
              ),
            ),

            GoRoute(
              path: AppRoutePath.EXPENSE_INPUT,
              builder: (context, state) {
                final expenseType = state.extra as ExpenseType;

                return ChangeNotifierProvider(
                  create: (_) => getIt<ExpenseInputViewModel>()..init(expenseType),
                  child: const ExpenseInputScreen(),
                );
              },
            ),

            GoRoute(
              path: AppRoutePath.IMAGE_CROP,
              builder: (context, state) {
                final File iamgeFile = state.extra as File;

                return ChangeNotifierProvider(
                  create: (_) => getIt<ImageCropViewModel>()..init(iamgeFile),
                  child: const ImageCropScreen(),
                );
              },
            ),

            GoRoute(
              path: AppRoutePath.EXPENSE_CONFIRM,
              builder: (context, state) {
                final initSettlement = state.extra as CreateSettlement;
                return ChangeNotifierProvider(
                  create: (_) => getIt<ExpenseConfirmViewModel>()..init(initSettlement),
                  child: const ExpenseConfirmScreen(),
                );
              },
            ),

            GoRoute(
              path: AppRoutePath.SETTLEMENT_COMPLETE,
              builder: (context, state) => SettlementCompleteScreen(
                participantCount: state.extra as int,
              ),
            ),

            GoRoute(
              path: AppRoutePath.SETTLEMENT_SEARCH,
              builder: (context, state) {
                return ChangeNotifierProvider(
                  create: (_) => getIt<SettlementSearchViewModel>(),
                  child: const SettlementSearchScreen(),
                );
              },
            ),

            GoRoute(
              path: AppRoutePath.SETTLEMENT_DETAIL,
              builder: (context, state) {
                final settlementDetail = state.extra as CreateSettlementResponseDto;
                return ChangeNotifierProvider(
                  create: (_) => getIt<SettlementDetailViewModel>()..init(settlementDetail),
                  child: const SettlementDetailScreen(),
                );
              },
            ),

            GoRoute(
              path: AppRoutePath.SETTLEMENT_EDIT,
              builder: (context, state) {
                final settlementDetail = state.extra as CreateSettlementResponseDto;
                return ChangeNotifierProvider(
                  create: (_) => getIt<SettlementEditViewModel>()..init(settlementDetail),
                  child: const SettlementEditScreen(),
                );
              },
            ),

            GoRoute(
              path: AppRoutePath.EXPENSE,
              builder: (context, state) {
                return ChangeNotifierProvider(
                  create: (_) => getIt<ExpenseViewModel>(),
                  child: const ExpenseScreen(),
                );
              },
            ),

            GoRoute(
              path: AppRoutePath.SETTLEMENT_MODIFY_CONFIRM,
              builder: (context, state) {
                final initModifySettlement = state.extra as ModifySettlement;
                return ChangeNotifierProvider(
                  create: (_) => getIt<SettlementModifyConfirmViewModel>()..init(initModifySettlement),
                  child: const SettlementModifyConfirmScreen(),
                );
              },
            ),

            GoRoute(
              path: AppRoutePath.NOTIFICATION,
              builder: (context, state) {
                return ChangeNotifierProvider(
                  create: (_) => getIt<NotificationViewModel>(),
                  child: const NotificationScreen(),
                );
              },
            ),

            GoRoute(
              path: AppRoutePath.MY_MENU,
              builder: (context, state) {
                return ChangeNotifierProvider(
                  create: (_) => getIt<MyMenuViewModel>(),
                  child: const MyMenuScreen(),
                );
              },
            ),

            GoRoute(
              path: AppRoutePath.EDIT_MY_INFO,
              builder: (context, state) {
                return ChangeNotifierProvider(
                  create: (_) => getIt<EditMyInfoViewModel>(),
                  child: const EditMyInfoScreen(),
                );
              },
            ),

            GoRoute(
              path: AppRoutePath.TERMS,
              builder: (context, state) {
                return TermsScreen();
              },
            ),

            GoRoute(
              path: AppRoutePath.PRIVACY,
              builder: (context, state) {
                return PrivacyScreen();
              },
            ),
          ],
        ),

        GoRoute(
          path: AppRoutePath.ANNOUNCEMENT,
          builder: (context, state) {
            return ChangeNotifierProvider(
              create: (_) => getIt<AnnouncementViewModel>(),
              child: const AnnouncementScreen(),
            );
          },
        ),

        GoRoute(
          path: AppRoutePath.ANNOUNCEMENT_DETAIL,
          builder: (context, state) {
            final item = state.extra as AnnouncementDetailResponseDto;

            return ChangeNotifierProvider(
              create: (_) => getIt<AnnouncementViewModel>(),
              child: AnnouncementDetailScreen(item: item,),
            );
          },
        ),

        GoRoute(
          path: AppRoutePath.INQUIRY_FROM,
          builder: (context, state) {
            return ChangeNotifierProvider(
              create: (_) => getIt<InquiryViewModel>(),
              child: const InquiryFromScreen(),
            );
          },
        ),

        GoRoute(
          path: AppRoutePath.INQUIRY_INPUT,
          builder: (context, state) {
            return ChangeNotifierProvider(
              create: (_) => getIt<InquiryViewModel>(),
              child: const InquiryInputScreen(),
            );
          },
        ),

        GoRoute(
          path: AppRoutePath.INQUIRY_LIST,
          builder: (context, state) {
            return ChangeNotifierProvider(
              create: (_) => getIt<InquiryViewModel>(),
              child: const InquiryListScreen(),
            );
          },
        ),

        GoRoute(
          path: AppRoutePath.INQUIRY_DETAIL,
          builder: (context, state) {
            final item = state.extra as SavedInquiryResponseDto;

            return ChangeNotifierProvider(
              create: (_) => getIt<InquiryViewModel>(),
              child: InquiryDetailScreen(item: item,),
            );
          },
        ),

        GoRoute(
          path: AppRoutePath.INQUIRY_EDIT,
          builder: (context, state) {
            final item = state.extra as SavedInquiryResponseDto;
            return ChangeNotifierProvider(
              create: (_) => getIt<InquiryViewModel>(),
              child: InquiryEditScreen(item: item,),
            );
          },
        ),

        GoRoute(
          path: AppRoutePath.SIGNOUT,
          builder: (context, state) {
            return ChangeNotifierProvider(
              create: (_) => getIt<SignoutViewModel>(),
              child: const SignoutScreen(),
            );
          },
        ),

        /**
         * Bottom Nav 를 정의 한 곳.
         * 스택을 추가 할 수 있게 만들었기 때문에 후에 스택 스크린을 추가하실수 있어요.
         */
        StatefulShellRoute.indexedStack(
            builder: (conetext, state, navigationShell) {
              return ScaffoldWithNavBar(navigationShell: navigationShell);
            },
            branches: [
              StatefulShellBranch(
                routes: [
                  GoRoute(
                      path: AppRoutePath.MAIN,
                      builder: (context, state) => ChangeNotifierProvider(
                        create: (_) => getIt<MainViewModel>(),
                        child: const MainScreen(),
                      ),
                      ///이런식으로 하위 스택 쌓을 수 있음
                      routes: [
                        // GoRoute(
                        //   path: AppRoutePath.LAUNCH,
                        //   builder: (context, state) {
                        //     final launchMenu = state.extra as Uint8List?;
                        //     return LaunchMenuScreen(launchMenu: launchMenu);
                        //   },
                        // ),
                        // GoRoute(
                        //   path: AppRoutePath.WEATHER,
                        //   builder: (context, state) {
                        //     return ChangeNotifierProvider(
                        //       create: (_) => getIt<WeatherViewModel>(),
                        //       child: const WeatherScreen(),
                        //     );
                        //   },
                        // )
                      ]
                  ),
                ],
              ),
              StatefulShellBranch(
                routes: [
                  GoRoute(
                    path: AppRoutePath.SETTLEMENT,
                    builder: (context, state) => ChangeNotifierProvider(
                      create: (_) => getIt<SettlementViewModel>()..init(),
                      child: const SettlementScreen(),
                    ),
                  )
                ],
              ),
              StatefulShellBranch(
                routes: [
                  GoRoute(
                    path: AppRoutePath.FRIEND,
                    builder: (context, state) => ChangeNotifierProvider(
                      create: (_) => getIt<FriendViewModel>(),
                      child: const FriendScreen(),
                    ),
                  )
                ],
              ),
            ]
        )
      ]
  );
}