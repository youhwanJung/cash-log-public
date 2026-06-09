import 'package:cash_log_app/core/navigation/TabReselectNotifier.dart';
import 'package:cash_log_app/core/navigation/app_router.dart';
import 'package:cash_log_app/core/util/logger.dart';
import 'package:cash_log_app/env_keys.dart';
import 'package:cash_log_app/feature/presentation/online_status_view_model.dart';
import 'package:cash_log_app/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:kakao_flutter_sdk_share/kakao_flutter_sdk_share.dart';
import 'package:provider/provider.dart';
import 'app.dart';
import 'core/di/di_setup.dart';

final _router = AppRouter.router;

Future<void> main() async {
  final widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  await dotenv.load(fileName: ".env");

  final kakaoNativeAppKey = dotenv.env[EnvKeys.kakaoNativeAppKey];

  print("디버그 모드");
  appLog("릴리즈 모드");

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await KakaoSdk.init(
    nativeAppKey: kakaoNativeAppKey ?? "",
    loggingEnabled: true,
  );

  diSetup();

  runApp(
    MultiProvider(providers: [
      ChangeNotifierProvider(
        create: (_) => TabReselectNotifier(),
      ),
      ChangeNotifierProvider(
        create: (_) => getIt<OnlineStatusViewModel>(),
      ),
    ], child: MyApp(router: _router)),
  );
}