import 'package:flutter/material.dart';
import 'package:sog/my_colors.dart';

class ProductAnalizeCard extends StatefulWidget {
  const ProductAnalizeCard({super.key});

  @override
  State<ProductAnalizeCard> createState() => _ProductAnalizeCardState();
}

class _ProductAnalizeCardState extends State<ProductAnalizeCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        border: Border.all(
          color: Mycolors.primary,
          width: 1,
          strokeAlign: BorderSide.strokeAlignOutside,
        ),
        color: Colors.white,
        borderRadius: BorderRadius.circular(36),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 5,
            child: Container(
              height: 210,
              margin: EdgeInsets.only(top: 16, right: 16, bottom: 16),
              decoration: BoxDecoration(
                border: Border.all(
                  color: Mycolors.primary,
                  width: 1,
                  strokeAlign: BorderSide.strokeAlignOutside,
                ),
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(36),
                child: Image.asset("assets/icons/image.png", scale: 7),
              ),
            ),
          ),
          Expanded(
            flex: 7,
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  margin: EdgeInsets.only(
                    left: 16.0,
                    top: 16.0,
                    right: 16.0,
                    bottom: 0.0,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Mycolors.primary,
                      width: 1,
                      strokeAlign: BorderSide.strokeAlignOutside,
                    ),
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "اسم المنتج",
                            style: TextStyle(
                              color: Mycolors.black,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'DIN',
                            ),
                          ),
                          Row(
                            children: [
                              Text(
                                "10,000",
                                style: TextStyle(
                                  color: Mycolors.black,
                                  fontSize: 16,
                                  fontFamily: 'DIN',
                                ),
                              ),
                              SizedBox(width: 5),
                              Text(
                                "د.ع",
                                style: TextStyle(
                                  color: Mycolors.black,
                                  fontSize: 14,
                                  fontFamily: 'DIN',
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(
                          Icons.more_vert,
                          color: Mycolors.black,
                          size: 30,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(
                    left: 16.0,
                    top: 8.0,
                    right: 16.0,
                    bottom: 8.0,
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Mycolors.primary,
                      width: 1,
                      strokeAlign: BorderSide.strokeAlignOutside,
                    ),
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "المخزون",
                        style: TextStyle(
                          color: Mycolors.black,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'DIN',
                        ),
                      ),
                      Text(
                        "10",
                        style: TextStyle(
                          color: Mycolors.black,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'DIN',
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(
                    left: 16.0,
                    top: 0.0,
                    right: 16.0,
                    bottom: 8.0,
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Mycolors.primary,
                      width: 1,
                      strokeAlign: BorderSide.strokeAlignOutside,
                    ),
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "اجمالي المبيعات",
                        style: TextStyle(
                          color: Mycolors.black,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'DIN',
                        ),
                      ),
                      Text(
                        "2",
                        style: TextStyle(
                          color: Mycolors.black,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'DIN',
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(
                    left: 16.0,
                    top: 0.0,
                    right: 16.0,
                    bottom: 16.0,
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Mycolors.secondary,
                      width: 1,
                      strokeAlign: BorderSide.strokeAlignOutside,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Mycolors.sucsses.withOpacity(0.4),
                        spreadRadius: 1,
                        blurRadius: 5,
                        offset: Offset(0, 3),
                      ),
                    ],
                    color: Mycolors.sucsses,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "الأجمالي",
                        style: TextStyle(
                          color: Mycolors.primary,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'DIN',
                        ),
                      ),
                      Row(
                        children: [
                          Text(
                            "20,000",
                            style: TextStyle(
                              color: Mycolors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'DIN',
                            ),
                          ),
                          SizedBox(width: 5),
                          Text(
                            "د.ع",
                            style: TextStyle(
                              color: Mycolors.black,
                              fontSize: 14,
                              fontFamily: 'DIN',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
