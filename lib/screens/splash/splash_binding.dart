import 'package:get/get.dart';
import 'package:document_viewer_all_in_one/screens/splash/splash_controller.dart';
import 'package:document_viewer_all_in_one/services/app_lifecycle_service.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SplashController>(() => SplashController());
    Get.put(AppLifecycleService(), permanent: true);
  }
}
