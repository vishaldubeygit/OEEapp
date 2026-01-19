import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oee_dashboard/constants/colors.dart';
import 'package:oee_dashboard/screens/chart_view_screen.dart';
import 'package:oee_dashboard/widgets/bottom_navigation_widget.dart';
import 'package:oee_dashboard/widgets/header_widget.dart';

class HomeScreenController extends GetxController {
  var currentIndex = 0.obs;
  
  void changePage(int index) {
    currentIndex.value = index;
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeScreenController controller = Get.put(HomeScreenController());

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            const HeaderWidget(), // Fixed Header
            Expanded(
              child: Obx(() {
                 switch (controller.currentIndex.value) {
                   case 0:
                     return const ChartViewScreen();
                   default:
                     return const Center(child: Text("Coming Soon", style: TextStyle(color: AppColors.textWhite)));
                 }
              }),
            ),
          ],
        ),
      ),
      endDrawer: Drawer(
        backgroundColor: AppColors.background,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
             const DrawerHeader(
              decoration: BoxDecoration(color: AppColors.metricCardBackground),
              child: Text(
                'Notifications',
                style: TextStyle(color: AppColors.textWhite, fontSize: 24),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.notifications_off_outlined, color: AppColors.textLightGray),
              title: const Text('No notifications', style: TextStyle(color: AppColors.textLightGray)),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Obx(() => BottomNavigationWidget(
        currentIndex: controller.currentIndex.value,
        onTap: controller.changePage,
      )),
    );
  }
}
