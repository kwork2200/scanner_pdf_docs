import 'package:get/get.dart';
import 'package:document_viewer_all_in_one/screens/picture_quality/picture_quality_controller.dart';

class PictureQualityBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PictureQualityController>(() => PictureQualityController());
  }
}
