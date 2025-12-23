import 'package:flutter/material.dart';
import 'package:sog/chat.dart';
import 'package:sog/my_colors.dart';

class SupportCard extends StatelessWidget {
  const SupportCard({super.key});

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
              color: Mycolors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Image.asset(
                      'assets/images/profile.png',
                      width: 50,
                      height: 50,
                    ),
                    SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "أسم المستخدم",
                          style: TextStyle(
                            color: Mycolors.primary,
                            fontSize: 18,
                            fontFamily: 'DIN',
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "0770 000 0000",
                          textDirection: TextDirection.ltr,
                          style: TextStyle(
                            color: Mycolors.primary,
                            fontSize: 14,
                            fontFamily: 'DIN',
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "قبل 3 أيام",
                      textDirection: TextDirection.ltr,
                      style: TextStyle(
                        color: Mycolors.primary,
                        fontSize: 14,
                        fontFamily: 'DIN',
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Text(
                          "نسخ رقم الهاتف",
                          style: TextStyle(
                            color: Mycolors.primary,
                            fontSize: 14,
                            fontFamily: 'DIN',
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(width: 5),
                        Icon(
                          Icons.copy_outlined,
                          color: Mycolors.primary,
                          size: 20,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            decoration: BoxDecoration(
              border: Border.all(
                color: Mycolors.primary,
                width: 1,
                strokeAlign: BorderSide.strokeAlignOutside,
              ),
              color: Mycolors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              "مرحبا أريد المساعدة في خصوص الطلب رقم 123456",
              style: TextStyle(
                color: Mycolors.primary,
                fontSize: 18,
                fontFamily: 'DIN',
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Chat()),
                    );
                  },
                  child: Container(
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
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.chat_rounded,
                          color: Mycolors.secondary,
                          size: 20,
                        ),
                        SizedBox(width: 10),
                        Text(
                          "محادثة",
                          style: TextStyle(
                            color: Mycolors.secondary,
                            fontSize: 20,
                            fontFamily: 'DIN',
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: Container(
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
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.ios_share_rounded,
                        color: Mycolors.secondary,
                        size: 20,
                      ),
                      SizedBox(width: 10),
                      Text(
                        "مشاركة",
                        style: TextStyle(
                          color: Mycolors.secondary,
                          fontSize: 20,
                          fontFamily: 'DIN',
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
