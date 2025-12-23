import 'package:flutter/material.dart';
import 'package:sog/my_colors.dart';

class OrderCard extends StatelessWidget {
  final String orderStatus;
  final String name;
  final String phone;
  final String adress;
  final String detils;
  final String notes;
  final String price;
  final int id;
  final String creaedAt;
  const OrderCard({
    super.key,
    required this.orderStatus,
    required this.name,
    required this.phone,
    required this.adress,
    required this.detils,
    required this.notes,
    required this.price,
    required this.id,
    required this.creaedAt,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                creaedAt,
                style: TextStyle(
                  color: Mycolors.primary,
                  fontSize: 20,
                  fontFamily: 'DIN',
                  fontWeight: FontWeight.bold,
                ),
              ),
              Image.asset(
                'assets/icons/logo2.png',
                scale: 16,
                color: Mycolors.primary,
              ),
              Text(
                "#$id",
                style: TextStyle(
                  color: Mycolors.primary,
                  fontSize: 20,
                  fontFamily: 'DIN',
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            decoration: BoxDecoration(
              border: Border.all(
                color: Mycolors.primary,
                width: 1,
                strokeAlign: BorderSide.strokeAlignOutside,
              ),
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Text(
                  "الأسم : ",
                  style: TextStyle(
                    color: Mycolors.black,
                    fontSize: 16,
                    fontFamily: 'DIN',
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  name,
                  style: TextStyle(
                    color: Mycolors.black,
                    fontSize: 16,
                    fontFamily: 'DIN',
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 10),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            decoration: BoxDecoration(
              border: Border.all(
                color: Mycolors.primary,
                width: 1,
                strokeAlign: BorderSide.strokeAlignOutside,
              ),
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Text(
                    "العنوان : ",
                    style: TextStyle(
                      color: Mycolors.black,
                      fontSize: 16,
                      fontFamily: 'DIN',
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Expanded(
                  flex: 4,
                  child: Text(
                    adress,
                    style: TextStyle(
                      color: Mycolors.black,
                      fontSize: 16,
                      fontFamily: 'DIN',
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 10),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            decoration: BoxDecoration(
              border: Border.all(
                color: Mycolors.primary,
                width: 1,
                strokeAlign: BorderSide.strokeAlignOutside,
              ),
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Text(
                  "الرقم : ",
                  style: TextStyle(
                    color: Mycolors.black,
                    fontSize: 16,
                    fontFamily: 'DIN',
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  phone,
                  textDirection: TextDirection.ltr,
                  style: TextStyle(
                    color: Mycolors.black,
                    fontSize: 16,
                    fontFamily: 'DIN',
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 10),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            decoration: BoxDecoration(
              border: Border.all(
                color: Mycolors.primary,
                width: 1,
                strokeAlign: BorderSide.strokeAlignOutside,
              ),
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Text(
                    "التفاصيل : ",
                    style: TextStyle(
                      color: Mycolors.black,
                      fontSize: 16,
                      fontFamily: 'DIN',
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Text(
                    detils,
                    style: TextStyle(
                      color: Mycolors.black,
                      fontSize: 16,
                      fontFamily: 'DIN',
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 10),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            decoration: BoxDecoration(
              border: Border.all(
                color: Mycolors.primary,
                width: 1,
                strokeAlign: BorderSide.strokeAlignOutside,
              ),
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Text(
                    "الملاحظات : ",
                    style: TextStyle(
                      color: Mycolors.black,
                      fontSize: 16,
                      fontFamily: 'DIN',
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Expanded(
                  flex: 5,
                  child: Text(
                    notes,
                    style: TextStyle(
                      color: Mycolors.black,
                      fontSize: 16,
                      fontFamily: 'DIN',
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 10),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            decoration: BoxDecoration(
              border: Border.all(
                color: Mycolors.primary,
                width: 1,
                strokeAlign: BorderSide.strokeAlignOutside,
              ),
              color: orderStatus == 'راجع'
                  ? Mycolors.errorText
                  : orderStatus == 'ملغي'
                  ? Mycolors.errorText
                  : Mycolors.secondary,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(
              child: Text(
                orderStatus,
                style: TextStyle(
                  color: orderStatus == 'راجع'
                      ? Mycolors.white
                      : orderStatus == 'ملغي'
                      ? Mycolors.white
                      : Mycolors.primary,
                  fontSize: 20,
                  fontFamily: 'DIN',
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          SizedBox(height: 10),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            decoration: BoxDecoration(
              border: Border.all(
                color: Mycolors.primary,
                width: 1,
                strokeAlign: BorderSide.strokeAlignOutside,
              ),
              color: Mycolors.primary,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Icons.arrow_back_ios_new_outlined,
                      color: Mycolors.secondary,
                      size: 30,
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        price,
                        style: TextStyle(
                          color: Mycolors.white,
                          fontSize: 24,
                          fontFamily: 'DIN',
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 5),
                      Text(
                        "د.ع",
                        style: TextStyle(
                          color: Mycolors.white,
                          fontSize: 16,
                          fontFamily: 'DIN',
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Icons.copy_all_rounded,
                      color: Mycolors.secondary,
                      size: 30,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
