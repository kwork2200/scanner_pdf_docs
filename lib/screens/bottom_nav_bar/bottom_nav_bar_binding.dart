import 'package:get/get.dart';
import 'package:document_viewer_all_in_one/screens/bottom_nav_bar/bottom_nav_bar_controller.dart';
import 'package:document_viewer_all_in_one/screens/scan/scan_controller.dart';
import 'package:document_viewer_all_in_one/screens/gallery/gallery_controller.dart';
import 'package:document_viewer_all_in_one/screens/tools/tools_controller.dart';
import 'package:document_viewer_all_in_one/screens/account/account_controller.dart';

class BottomNavBarBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BottomNavBarController>(() => BottomNavBarController());
    Get.lazyPut<ScanController>(() => ScanController());
    Get.lazyPut<GalleryController>(() => GalleryController());
    Get.lazyPut<ToolsController>(() => ToolsController());
    Get.lazyPut<AccountController>(() => AccountController());
  }
}
