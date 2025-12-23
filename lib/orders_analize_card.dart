import 'package:flutter/material.dart';
import 'package:sog/my_colors.dart';

class OrdersAnalizeCard extends StatelessWidget {
  const OrdersAnalizeCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20),
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      decoration: BoxDecoration(
        border: Border.all(
          color: Mycolors.primary,
          width: 1,
          strokeAlign: BorderSide.strokeAlignOutside,
        ),
        color: Colors.white,
        borderRadius: BorderRadius.circular(36),
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            decoration: BoxDecoration(
              border: Border.all(
                color: Mycolors.primary,
                width: 1,
                strokeAlign: BorderSide.strokeAlignOutside,
              ),
              color: Mycolors.primary,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Center(
              child: Text(
                "01/2026",
                style: TextStyle(
                  color: Mycolors.white,
                  fontSize: 20,
                  fontFamily: 'DIN',
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          SizedBox(height: 10),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            decoration: BoxDecoration(
              border: Border.all(
                color: Mycolors.primary,
                width: 1,
                strokeAlign: BorderSide.strokeAlignOutside,
              ),
              color: Mycolors.primary,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Center(
              child: Text(
                "عدد الطلبات: 150",
                style: TextStyle(
                  color: Mycolors.white,
                  fontSize: 20,
                  fontFamily: 'DIN',
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          SizedBox(height: 10),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            decoration: BoxDecoration(
              border: Border.all(
                color: Mycolors.primary,
                width: 1,
                strokeAlign: BorderSide.strokeAlignOutside,
              ),
              color: Mycolors.secondary,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Center(
              child: Text(
                "الأجمالي : 1,000,000 د.ع",
                style: TextStyle(
                  color: Mycolors.primary,
                  fontSize: 20,
                  fontFamily: 'DIN',
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
