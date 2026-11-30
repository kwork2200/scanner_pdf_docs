import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:document_viewer_all_in_one/ads/app_open_ad_manager.dart';
import 'package:document_viewer_all_in_one/routes/app_pages.dart';
import 'package:document_viewer_all_in_one/routes/app_routes.dart';
import 'package:document_viewer_all_in_one/screens/splash/splash_binding.dart';
import 'package:document_viewer_all_in_one/services/app_lifecycle_service.dart';
import 'package:document_viewer_all_in_one/services/remote_config_service.dart';
import 'package:document_viewer_all_in_one/utils/app_colors.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Initialize Google Mobile Ads
  await MobileAds.instance.initialize();
  print('✅ Google Mobile Ads initialized');

  // Preload App Open Ad immediately after AdMob initialization
  print('🔄 Preloading App Open Ad at app startup...');
  AppOpenAdManager.instance.loadAd();

  await RemoteConfigService.instance.initialize();
  Get.put(AppLifecycleService(), permanent: true);
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetMaterialApp(
          title: 'Document Viewer',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: AppColors.infoBlue),
            useMaterial3: true,
          ),
          debugShowCheckedModeBanner: false,
          initialBinding: SplashBinding(),
          initialRoute: AppRoutes.splash,
          getPages: AppPages.pages,
        );
      },
    );
  }
}
