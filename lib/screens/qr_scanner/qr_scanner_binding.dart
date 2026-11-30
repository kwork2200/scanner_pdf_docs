import 'package:get/get.dart';
import 'package:document_viewer_all_in_one/screens/qr_scanner/qr_scanner_controller.dart';

class QrScannerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<QrScannerController>(() => QrScannerController());
  }
}
