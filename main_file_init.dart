import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import '/services/remote_config_service.dart';
import 'firebase_options.dart';
import 'resources/bindings/bindings.dart';
import 'resources/routes/routes.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'resources/routes/routes_name.dart';
import 'resources/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
//Add this in the main after firebase 
  await RemoteConfigService.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (buildContext, orientation, screenType) {
        return GetMaterialApp(
          initialBinding: GlobalBinding(),
          title: 'Application',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.theme,
          initialRoute: RoutesName.splashScreen,
          getPages: AppRoutes.routes,
        );
      },
    );
  }
}
