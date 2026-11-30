import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:document_viewer_all_in_one/screens/bottom_nav_bar/bottom_nav_bar_controller.dart';
import 'package:document_viewer_all_in_one/screens/files/files_screen.dart';
import 'package:document_viewer_all_in_one/screens/home/home_screen.dart';
import 'package:document_viewer_all_in_one/screens/tools/tools_screen.dart';
import 'package:document_viewer_all_in_one/screens/account/account_screen.dart';
import 'package:document_viewer_all_in_one/utils/app_font_weights.dart';
import 'package:document_viewer_all_in_one/utils/app_texts.dart';
import 'package:document_viewer_all_in_one/utils/app_colors.dart';
import 'package:document_viewer_all_in_one/utils/app_dimensions.dart';
import 'package:document_viewer_all_in_one/widgets/sheets/scan_bottom_sheet.dart';
import 'package:document_viewer_all_in_one/widgets/components/ads/hybrid_banner_ad_widget.dart';

class BottomNavBrScreen extends GetView<BottomNavBarController> {
   BottomNavBrScreen({super.key});

  final List<Widget> _tabs = [const HomeTab(), const FilesTab(), const ToolsScreen(), const AccountScreen()];

  void showScanBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const ScanBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() => _tabs[controller.currentIndex.value]),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Obx(() {
            return BottomNavigationBar(
              type: BottomNavigationBarType.fixed,
              selectedLabelStyle: TextStyle(fontWeight: AppFontWeights.bold),
              unselectedLabelStyle: TextStyle(fontWeight: AppFontWeights.bold),
              currentIndex: controller.currentIndex.value,
              onTap: (index) {
                controller.changeTab(index);
              },
              selectedItemColor: AppColors.infoBlue,
              unselectedItemColor: AppColors.grey,
              items: [
                BottomNavigationBarItem(icon: Icon(Icons.home), label: AppTexts.navHome),
                BottomNavigationBarItem(icon: Icon(Icons.folder), label: AppTexts.files),
                BottomNavigationBarItem(icon: Icon(Icons.widgets_outlined), label: AppTexts.tools),
                BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: AppTexts.account),
              ],
            );
          }),
          const SafeArea(
            top: false,
            child: HybridBannerAdWidget(),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showScanBottomSheet(context),
        backgroundColor: AppColors.infoBlue,
        child: Icon(Icons.add, size: AppDimensions.iconLarge, color: AppColors.whiteColor),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
