import 'package:flutter/material.dart';
import 'package:sog/my_colors.dart';
import 'package:sog/support_card.dart';

class Support extends StatelessWidget {
  const Support({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Mycolors.white,
        appBar: AppBar(
          title: Text(
            'الدعم والمساعدة',
            style: TextStyle(color: Mycolors.primary, fontSize: 24),
          ),
          toolbarHeight: 70,
          backgroundColor: Mycolors.white,
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(40),
            child: ClipRRect(
              borderRadius: const BorderRadius.all(Radius.circular(10)),
              child: Container(
                height: 40,
                margin: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(Radius.circular(10)),
                  color: Mycolors.primary.withAlpha(50),
                ),
                child: TabBar(
                  indicatorSize: TabBarIndicatorSize.tab,
                  dividerColor: Colors.transparent,
                  // ignore: deprecated_member_use
                  overlayColor: MaterialStateProperty.all(
                    Mycolors.secondary.withAlpha(100),
                  ),
                  indicator: BoxDecoration(
                    color: Mycolors.primary,
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                  labelColor: Colors.white,
                  unselectedLabelColor: Mycolors.primary,
                  tabs: const [
                    TabItem(title: 'قيد الأنتضار', count: 0),
                    TabItem(title: 'تم الرد', count: 0),
                  ],
                ),
              ),
            ),
          ),
        ),
        body: TabBarView(
          children: [
            ListView.separated(
              padding: EdgeInsets.only(top: 20, bottom: 20),
              separatorBuilder: (context, index) => SizedBox(height: 16),
              itemBuilder: (context, index) => SupportCard(),
              itemCount: 3,
            ),
            ListView.separated(
              padding: EdgeInsets.only(top: 20, bottom: 20),
              separatorBuilder: (context, index) => SizedBox(height: 16),
              itemBuilder: (context, index) => SupportCard(),
              itemCount: 3,
            ),
          ],
        ),
      ),
    );
  }
}

class TabItem extends StatelessWidget {
  final String title;
  final int count;

  const TabItem({super.key, required this.title, required this.count});

  @override
  Widget build(BuildContext context) {
    return Tab(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(title, overflow: TextOverflow.ellipsis),
          count > 0
              ? Container(
                  margin: const EdgeInsetsDirectional.only(start: 5),
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      count > 9 ? "9+" : count.toString(),
                      style: const TextStyle(
                        color: Colors.black54,
                        fontSize: 10,
                      ),
                    ),
                  ),
                )
              : const SizedBox(width: 0, height: 0),
        ],
      ),
    );
  }
}
