import 'package:flutter/material.dart';
import 'package:sog/clients_analize.dart';
import 'package:sog/my_colors.dart';
import 'package:sog/orders_analize_card.dart';
import 'package:sog/products_analize_card.dart';

class Analize extends StatelessWidget {
  const Analize({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Mycolors.white,
        appBar: AppBar(
          toolbarHeight: 20,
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
                  indicator: const BoxDecoration(
                    color: Mycolors.primary,
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                  labelColor: Colors.white,
                  unselectedLabelColor: Mycolors.primary,
                  tabs: const [
                    TabItem(title: 'الطلبات', count: 0),
                    TabItem(title: 'المنتجات', count: 0),
                    TabItem(title: 'الزبائن', count: 0),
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
              itemBuilder: (context, index) => OrdersAnalizeCard(),
              itemCount: 3,
            ),
            ListView.separated(
              padding: EdgeInsets.only(top: 20, bottom: 20),
              separatorBuilder: (context, index) => SizedBox(height: 16),
              itemBuilder: (context, index) => ProductAnalizeCard(),
              itemCount: 3,
            ),
            ClientsAnalize(),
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
