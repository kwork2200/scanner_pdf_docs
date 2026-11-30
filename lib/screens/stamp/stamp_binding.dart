import 'package:get/get.dart';
import 'package:document_viewer_all_in_one/screens/stamp/stamp_controller.dart';
import 'package:document_viewer_all_in_one/screens/stamp/stamp_screen.dart';

class StampBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StampController>(() => StampController());
  }
}
