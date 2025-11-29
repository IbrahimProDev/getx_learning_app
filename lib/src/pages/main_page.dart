import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_app/src/controller/navigation_controller.dart';
import 'package:getx_app/src/pages/profile_page.dart';
import 'package:getx_app/src/pages/home_page.dart';
import 'package:getx_app/src/pages/search_page.dart';

class MainPage extends StatelessWidget {
  MainPage({super.key});
  final NavigationController controller = Get.put(NavigationController());
  final List<Widget> pages = [HomePage(), SearchPage(), ProfilePage()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() => pages[controller.currentIndex.value]),
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
          ],

          currentIndex: controller.currentIndex.value,
          onTap: controller.changePage,
          selectedItemColor: Colors.deepOrange,
          unselectedItemColor: Colors.brown,
        ),
      ),
    );
  }
}
