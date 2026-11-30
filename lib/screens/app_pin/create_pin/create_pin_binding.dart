import 'package:get/get.dart';
import 'package:document_viewer_all_in_one/screens/app_pin/create_pin/create_pin_controller.dart';

class CreatePinBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CreatePinController>(() => CreatePinController());
  }
}
