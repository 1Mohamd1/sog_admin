import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:sog/my_colors.dart';
import 'package:sog/orders_page.dart';
import 'package:sog/support.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int activeIndex = 0;
  final CarouselSliderController controller = CarouselSliderController();
  final urlImages = [
    'assets/images/slide.png',
    'assets/images/slide.png',
    'assets/images/slide.png',
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        SizedBox(height: 20),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CarouselSlider.builder(
              carouselController: controller,
              itemCount: urlImages.length,
              itemBuilder: (context, index, realIndex) {
                final urlImage = urlImages[index];
                return buildImage(urlImage, index);
              },
              options: CarouselOptions(
                aspectRatio: 2.5 / 1,
                autoPlay: true,
                enableInfiniteScroll: true,
                autoPlayAnimationDuration: Duration(seconds: 2),
                enlargeCenterPage: true,
                onPageChanged: (index, reason) =>
                    setState(() => activeIndex = index),
              ),
            ),
            SizedBox(height: 12),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
              decoration: BoxDecoration(
                border: Border.all(
                  color: Mycolors.primary,
                  width: 2,
                  strokeAlign: BorderSide.strokeAlignOutside,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: buildIndicator(),
            ),
            SizedBox(height: 20),
            Container(
              height: 55,
              margin: EdgeInsets.symmetric(horizontal: 20),
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                border: Border.all(
                  color: Mycolors.primary,
                  width: 1,
                  strokeAlign: BorderSide.strokeAlignOutside,
                ),
                color: Mycolors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    margin: EdgeInsets.only(right: 10, bottom: 5),
                    child: Text(
                      "ابحث عن طلب",
                      style: TextStyle(
                        color: Mycolors.primary,
                        fontSize: 20,
                        fontFamily: 'DIN',
                      ),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.only(right: 10, left: 10),
                    decoration: BoxDecoration(
                      color: Mycolors.primary,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Icon(Icons.search, color: Mycolors.white),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20.0,
                vertical: 10,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                OrdersPage(orderStatus: 'قيد الموافقة'),
                          ),
                        );
                      },
                      child: Container(
                        height: 130,
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Mycolors.primary,
                            width: 1,
                            strokeAlign: BorderSide.strokeAlignOutside,
                          ),
                          color: Mycolors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/icons/waitingto.png',
                              scale: 9,
                              color: Mycolors.primary,
                            ),
                            Text(
                              'قيد',
                              style: TextStyle(
                                fontSize: 16,
                                fontFamily: 'DIN',
                                color: Mycolors.primary,
                              ),
                            ),
                            Text(
                              'الموافقة',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'DIN',
                                color: Mycolors.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                OrdersPage(orderStatus: 'قيد التجهيز'),
                          ),
                        );
                      },
                      child: Container(
                        height: 130,
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Mycolors.primary,
                            width: 1,
                            strokeAlign: BorderSide.strokeAlignOutside,
                          ),
                          color: Mycolors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/icons/prepering.png',
                              scale: 9,
                              color: Mycolors.primary,
                            ),
                            Text(
                              'قيد',
                              style: TextStyle(
                                fontSize: 16,
                                fontFamily: 'DIN',
                                color: Mycolors.primary,
                              ),
                            ),
                            Text(
                              'التجهيز',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'DIN',
                                color: Mycolors.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                OrdersPage(orderStatus: 'تــم التجهيز'),
                          ),
                        );
                      },
                      child: Container(
                        height: 130,
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Mycolors.primary,
                            width: 1,
                            strokeAlign: BorderSide.strokeAlignOutside,
                          ),
                          color: Mycolors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/icons/PREPERED.png',
                              scale: 9,
                              color: Mycolors.primary,
                            ),
                            Text(
                              'تـــم',
                              style: TextStyle(
                                fontSize: 16,
                                fontFamily: 'DIN',
                                color: Mycolors.primary,
                              ),
                            ),
                            Text(
                              'التجهيز',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'DIN',
                                color: Mycolors.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                OrdersPage(orderStatus: 'قيد الأنتضار'),
                          ),
                        );
                      },
                      child: Container(
                        height: 130,
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Mycolors.primary,
                            width: 1,
                            strokeAlign: BorderSide.strokeAlignOutside,
                          ),
                          color: Mycolors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/icons/waiting.png',
                              scale: 9,
                              color: Mycolors.primary,
                            ),
                            Text(
                              'قيد',
                              style: TextStyle(
                                fontSize: 16,
                                fontFamily: 'DIN',
                                color: Mycolors.primary,
                              ),
                            ),
                            Text(
                              'الأنتظار',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'DIN',
                                color: Mycolors.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                OrdersPage(orderStatus: 'قيد التوصيل'),
                          ),
                        );
                      },
                      child: Container(
                        height: 130,
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Mycolors.primary,
                            width: 1,
                            strokeAlign: BorderSide.strokeAlignOutside,
                          ),
                          color: Mycolors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/icons/onWay.png',
                              scale: 9,
                              color: Mycolors.primary,
                            ),
                            Text(
                              'قيد',
                              style: TextStyle(
                                fontSize: 16,
                                fontFamily: 'DIN',
                                color: Mycolors.primary,
                              ),
                            ),
                            Text(
                              'التوصيل',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'DIN',
                                color: Mycolors.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                OrdersPage(orderStatus: 'تــم التوصيل'),
                          ),
                        );
                      },
                      child: Container(
                        height: 130,
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Mycolors.primary,
                            width: 1,
                            strokeAlign: BorderSide.strokeAlignOutside,
                          ),
                          color: Mycolors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/icons/delivered.png',
                              scale: 9,
                              color: Mycolors.primary,
                            ),
                            Text(
                              'تـــم',
                              style: TextStyle(
                                fontSize: 16,
                                fontFamily: 'DIN',
                                color: Mycolors.primary,
                              ),
                            ),
                            Text(
                              'التوصيل',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'DIN',
                                color: Mycolors.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20.0,
                vertical: 10,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                OrdersPage(orderStatus: 'راجع'),
                          ),
                        );
                      },
                      child: Container(
                        height: 110,
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Mycolors.primary,
                            width: 1,
                            strokeAlign: BorderSide.strokeAlignOutside,
                          ),
                          color: Mycolors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/icons/canceled.png',
                              scale: 9,
                              color: Mycolors.primary,
                            ),
                            SizedBox(width: 15),
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'ملغي',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontFamily: 'DIN',
                                    color: Mycolors.primary,
                                  ),
                                ),
                                Text(
                                  'أو راجع',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    fontFamily: 'DIN',
                                    color: Mycolors.primary,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => Support()),
                        );
                      },
                      child: Container(
                        height: 110,
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Mycolors.primary,
                            width: 1,
                            strokeAlign: BorderSide.strokeAlignOutside,
                          ),
                          color: Mycolors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/icons/service.png',
                              scale: 9,
                              color: Mycolors.primary,
                            ),
                            SizedBox(width: 15),
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'طلبات',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontFamily: 'DIN',
                                    color: Mycolors.primary,
                                  ),
                                ),
                                Text(
                                  'الدعـــم',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    fontFamily: 'DIN',
                                    color: Mycolors.primary,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget buildIndicator() => AnimatedSmoothIndicator(
    onDotClicked: animateToSlide,
    effect: ExpandingDotsEffect(
      dotWidth: 10,
      dotHeight: 7,
      activeDotColor: Mycolors.primary,
      dotColor: Mycolors.grey.withAlpha(0),
    ),
    activeIndex: activeIndex,
    count: urlImages.length,
  );

  void animateToSlide(int index) => controller.animateToPage(index);
}

Widget buildImage(String urlImage, int index) => ClipRRect(
  borderRadius: BorderRadius.circular(25),
  child: Container(
    width: double.infinity,
    height: double.infinity,
    color: Colors.grey[200],
    child: Image.asset(urlImage, fit: BoxFit.cover),
  ),
);

class CategoryCard extends StatelessWidget {
  final String imagePath;
  final String categoryName;

  const CategoryCard({
    super.key,
    required this.imagePath,
    required this.categoryName,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      margin: EdgeInsets.symmetric(horizontal: 5),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(15),
            ),
            child: Image.asset(imagePath.trim(), fit: BoxFit.contain),
          ),
          SizedBox(height: 8),
          Text(
            categoryName,
            style: TextStyle(
              fontSize: 14,
              fontFamily: 'DIN',
              color: Mycolors.primary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
