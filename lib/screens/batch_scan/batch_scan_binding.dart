import 'package:get/get.dart';
import 'package:document_viewer_all_in_one/screens/batch_scan/batch_scan_controller.dart';
import 'package:document_viewer_all_in_one/screens/batch_scan/batch_scan_screen.dart';

class BatchScanBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BatchScanController>(() => BatchScanController());
  }
}
