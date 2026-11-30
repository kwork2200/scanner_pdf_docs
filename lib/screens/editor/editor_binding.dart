import 'package:get/get.dart';
import 'package:document_viewer_all_in_one/screens/scan/scan_controller.dart';

class EditorBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ScanController>(() => ScanController());
  }
}
