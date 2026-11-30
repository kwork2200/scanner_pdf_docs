import 'package:get/get.dart';
import 'package:document_viewer_all_in_one/screens/signature/signature_controller.dart';
import 'package:document_viewer_all_in_one/screens/signature/signature_screen.dart';

class SignatureBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SignatureController>(() => SignatureController());
  }
}
