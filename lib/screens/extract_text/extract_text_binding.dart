import 'package:get/get.dart';
import 'package:document_viewer_all_in_one/screens/extract_text/extract_text_controller.dart';
import 'package:document_viewer_all_in_one/screens/extract_text/extract_text_screen.dart';

class ExtractTextBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ExtractTextController>(() => ExtractTextController());
  }
}
