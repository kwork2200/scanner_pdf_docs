import 'package:get/get.dart';
import 'package:document_viewer_all_in_one/screens/tools/tools_controller.dart';

class ToolsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ToolsController>(() => ToolsController());
  }
}
