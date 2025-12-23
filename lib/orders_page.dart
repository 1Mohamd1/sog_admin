import 'package:flutter/material.dart';
import 'package:sog/my_colors.dart';
import 'package:sog/order_card.dart';

class OrdersPage extends StatelessWidget {
  final String orderStatus;
  const OrdersPage({super.key, required this.orderStatus});

  @override
  Widget build(BuildContext context) {
    int orderCount = 1;
    return Scaffold(
      backgroundColor: Mycolors.white,
      appBar: AppBar(
        title: Text('$orderStatus : $orderCount'),
        surfaceTintColor: Mycolors.white,
        backgroundColor: Mycolors.white,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.search),
          ),
          IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.sort_rounded),
          ),
        ],
        centerTitle: false,
      ),
      body: ListView.builder(
        itemBuilder: (context, index) => OrderCard(
          orderStatus: orderStatus,
          name: "الاسم",
          phone: "0770 000 0000",
          adress: "المحافظة - المنطقة - اقرب نقطة دالة",
          detils: "تفاصيل الطلب",
          notes: "الملاحظات",
          price: "10,000",
          id: 123456,
          creaedAt: "1/1/2026",
        ),
        itemCount: orderCount,
      ),
    );
  }
}
