import 'package:get/get.dart';
import 'package:document_viewer_all_in_one/screens/account/account_controller.dart';

class AccountBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AccountController>(() => AccountController());
  }
}
