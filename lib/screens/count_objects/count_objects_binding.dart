import 'package:get/get.dart';
import 'package:document_viewer_all_in_one/screens/count_objects/count_objects_controller.dart';

class CountObjectsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CountObjectsController>(() => CountObjectsController());
  }
}
