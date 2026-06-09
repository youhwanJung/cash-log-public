import 'package:cash_log_app/core/navigation/app_route_path.dart';
import 'package:cash_log_app/feature/presentation/online_status_view_model.dart';
import 'package:cash_log_app/feature/presentation/splash/splash_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    final vm = context.read<SplashViewModel>();
    final onlineStatusVm = context.read<OnlineStatusViewModel>();
    final isLoggedIn = await vm.checkAutoLogin();
    if (!mounted) return;

    FlutterNativeSplash.remove();
    if (isLoggedIn) {
      onlineStatusVm.start();
      context.go(AppRoutePath.MAIN);
    } else {
      context.go(AppRoutePath.LOGIN);
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white, // 네이티브 스플래시 color랑 동일하게
      body: SizedBox.shrink(), // 빈 화면 (네이티브 스플래시가 덮고 있음)
    );
  }
}