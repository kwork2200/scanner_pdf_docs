import 'package:get/get.dart';
import 'package:document_viewer_all_in_one/screens/passport_scanner/passport_scanner_controller.dart';
import 'package:document_viewer_all_in_one/screens/passport_scanner/passport_scanner_screen.dart';

class PassportScannerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PassportScannerController>(() => PassportScannerController());
  }
}
