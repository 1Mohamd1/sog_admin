// ignore_for_file: file_names, non_constant_identifier_names
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sog/analize.dart';
import 'package:sog/home_page.dart';
import 'package:sog/my_colors.dart';
import 'package:sog/products_page.dart';
import 'package:sog/profile.dart';

class HomeController extends GetxController {
  final RxInt selectedIndex = 0.obs;
  final PageController pageController = PageController();
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final HomeController controller = Get.put(HomeController());
  final int locationsCount = 1;

  bool SelectedLocation = false;

  late final List<Widget> _pages = [
    HomePage(),
    ProductsPage(),
    Analize(),
    Profile(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Image.asset(
          "assets/icons/logo.png",
          key: const ValueKey('home_filled'),
          scale: 12,
          color: Mycolors.primary,
        ),
      ),
      body: PageView(
        physics: NeverScrollableScrollPhysics(),
        controller: controller.pageController,
        onPageChanged: (index) {
          controller.selectedIndex.value = index;
        },
        children: _pages,
      ),
      bottomNavigationBar: Obx(() {
        int index = controller.selectedIndex.value;
        return Container(
          decoration: const BoxDecoration(
            border: Border(top: BorderSide(color: Mycolors.primary, width: 2)),
          ),
          child: BottomNavigationBar(
            backgroundColor: Colors.white,
            currentIndex: index,
            showSelectedLabels: false,
            showUnselectedLabels: false,
            elevation: 0,
            selectedItemColor: Mycolors.primary,
            unselectedItemColor: Mycolors.primary,
            type: BottomNavigationBarType.fixed,
            onTap: (i) {
              controller.selectedIndex.value = i;
              controller.pageController.jumpToPage(i);
            },
            items: [
              BottomNavigationBarItem(
                icon: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  transitionBuilder: (child, animation) =>
                      FadeTransition(opacity: animation, child: child),
                  child: index == 0
                      ? Image.asset(
                          "assets/icons/home_filled.png",
                          key: const ValueKey('home_filled'),
                          scale: 12,
                          color: Mycolors.primary,
                        )
                      : Image.asset(
                          "assets/icons/home.png",
                          key: const ValueKey('home'),
                          scale: 15,
                          color: Mycolors.primary,
                        ),
                ),
                label: 'الرئيسية',
              ),
              BottomNavigationBarItem(
                icon: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  transitionBuilder: (child, animation) =>
                      FadeTransition(opacity: animation, child: child),
                  child: index == 1
                      ? Image.asset(
                          "assets/icons/orders_filled.png",
                          key: const ValueKey('orders_filled'),
                          scale: 12,
                          color: Mycolors.primary,
                        )
                      : Image.asset(
                          "assets/icons/orders.png",
                          key: const ValueKey('orders'),
                          scale: 15,
                          color: Mycolors.primary,
                        ),
                ),
                label: 'الطلبات',
              ),
              BottomNavigationBarItem(
                icon: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  transitionBuilder: (child, animation) =>
                      FadeTransition(opacity: animation, child: child),
                  child: index == 2
                      ? Image.asset(
                          "assets/icons/analize_filled.png",
                          key: const ValueKey('analize_filled'),
                          scale: 12,
                          color: Mycolors.primary,
                        )
                      : Image.asset(
                          "assets/icons/analize.png",
                          key: const ValueKey('analize'),
                          scale: 15,
                          color: Mycolors.primary,
                        ),
                ),
                label: 'تحليل البيانات',
              ),
              BottomNavigationBarItem(
                icon: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  transitionBuilder: (child, animation) =>
                      FadeTransition(opacity: animation, child: child),
                  child: index == 3
                      ? Image.asset(
                          "assets/icons/profile_filled.png",
                          key: const ValueKey('me_filled'),
                          scale: 12,
                          color: Mycolors.primary,
                        )
                      : Image.asset(
                          "assets/icons/profile.png",
                          key: const ValueKey('me'),
                          scale: 15,
                          color: Mycolors.primary,
                        ),
                ),
                label: 'انا',
              ),
            ],
          ),
        );
      }),
    );
  }
}
