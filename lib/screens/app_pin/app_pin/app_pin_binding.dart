import 'package:get/get.dart';
import 'package:document_viewer_all_in_one/screens/app_pin/app_pin/app_pin_controller.dart';

class AppPinBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AppPinController>(() => AppPinController());
  }
}
