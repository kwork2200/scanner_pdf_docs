import 'package:get/get.dart';
import 'package:document_viewer_all_in_one/screens/convert/convert_controller.dart';
import 'package:document_viewer_all_in_one/screens/convert/convert_screen.dart';

class ConvertBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ConvertController>(() => ConvertController());
  }
}
