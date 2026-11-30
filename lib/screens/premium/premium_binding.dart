import 'package:get/get.dart';
import 'package:document_viewer_all_in_one/screens/premium/premium_controller.dart';

class PremiumBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PremiumController>(() => PremiumController());
  }
}
