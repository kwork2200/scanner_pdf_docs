import 'package:get/get.dart';
import 'package:document_viewer_all_in_one/screens/app_pin/pin_verification/pin_verification_controller.dart';

class PinVerificationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PinVerificationController>(() => PinVerificationController());
  }
}
