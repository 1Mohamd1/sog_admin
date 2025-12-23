// ignore_for_file: deprecated_member_use, file_names

import 'package:flutter/material.dart';
import 'package:sog/my_colors.dart';

class ProductCard extends StatefulWidget {
  const ProductCard({super.key});

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  bool isHidden = false;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
          Container(
            height: 250,
            width: 180,
            decoration: BoxDecoration(
              border: Border.all(
                color: Mycolors.primary,
                width: 1,
                strokeAlign: BorderSide.strokeAlignOutside,
              ),
              color: Colors.white,
              borderRadius: BorderRadius.circular(36),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(36),
              child: Image.asset("assets/icons/image.png", scale: 7),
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
                      PopupMenuButton<String>(
                        padding: EdgeInsets.zero,
                        icon: Icon(
                          Icons.more_vert,
                          color: Mycolors.black,
                          size: 30,
                        ),
                        offset: Offset(
                          0,
                          40,
                        ), // يجعل القائمة تظهر أسفل الأيقونة
                        color: Colors.white, // لون خلفية القائمة
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                          side: BorderSide(color: Mycolors.primary, width: 1),
                        ),
                        onSelected: (String value) {
                          // هنا ضع ما تريده عند اختيار عنصر من القائمة
                        },
                        itemBuilder: (BuildContext context) => [
                          PopupMenuItem(
                            value: 'edit',
                            child: SizedBox(
                              width: double.infinity,
                              child: Text(
                                'تعديل',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Mycolors.primary,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                  fontFamily: 'DIN',
                                ),
                              ),
                            ),
                          ),
                          PopupMenuDivider(
                            color: Mycolors.primary,
                            thickness: 1,
                          ),
                          PopupMenuItem(
                            value: 'edit',
                            child: SizedBox(
                              width: double.infinity,
                              child: Text(
                                'اضافة خصم',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Mycolors.primary,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                  fontFamily: 'DIN',
                                ),
                              ),
                            ),
                          ),
                          PopupMenuDivider(
                            color: Mycolors.primary,
                            thickness: 1,
                          ),
                          PopupMenuItem(
                            value: 'edit',
                            child: SizedBox(
                              width: double.infinity,
                              child: Text(
                                'حذف',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Mycolors.errorText,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                  fontFamily: 'DIN',
                                ),
                              ),
                            ),
                          ),
                        ],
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
                        "المطلوب",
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
                GestureDetector(
                  onTap: () {
                    setState(() {
                      isHidden = !isHidden;
                    });
                  },
                  child: Container(
                    margin: EdgeInsets.only(
                      left: 16.0,
                      top: 0.0,
                      right: 16.0,
                      bottom: 16.0,
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: isHidden ? Mycolors.secondary : Mycolors.error,
                        width: 1,
                        strokeAlign: BorderSide.strokeAlignOutside,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: isHidden
                              ? Mycolors.secondary.withOpacity(0.4)
                              : Mycolors.errorText.withOpacity(0.4),
                          spreadRadius: 1,
                          blurRadius: 5,
                          offset: Offset(0, 3),
                        ),
                      ],
                      color: isHidden ? Mycolors.secondary : Mycolors.errorText,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          isHidden ? "عرض" : "اخفاء",
                          style: TextStyle(
                            color: isHidden ? Mycolors.primary : Mycolors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'DIN',
                          ),
                        ),
                        Icon(
                          isHidden ? Icons.visibility : Icons.visibility_off,
                          color: isHidden ? Mycolors.primary : Mycolors.white,
                        ),
                      ],
                    ),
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
