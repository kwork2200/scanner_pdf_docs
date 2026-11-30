import 'package:get/get.dart';
import 'package:document_viewer_all_in_one/screens/gallery/gallery_controller.dart';

class GalleryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<GalleryController>(() => GalleryController());
  }
}
