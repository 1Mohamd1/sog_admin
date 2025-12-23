import 'package:flutter/material.dart';
import 'package:sog/my_colors.dart';

class ClientsAnalize extends StatelessWidget {
  const ClientsAnalize({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Container(
          margin: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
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
                    "عدد الذكور",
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
                    "10",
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
        ),
        Container(
          margin: EdgeInsets.symmetric(horizontal: 20, vertical: 0),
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
                    "عدد الاناث",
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
                    "10",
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
        ),
        Container(
          margin: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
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
                    "عدد الذكور الذين قاموا بعمليات شراء",
                    style: TextStyle(
                      color: Mycolors.white,
                      fontSize: 18,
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
                    "10",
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
        ),
        Container(
          margin: EdgeInsets.symmetric(horizontal: 20, vertical: 0),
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
                    "عدد الأناث الذين قاموا بعمليات شراء",
                    style: TextStyle(
                      color: Mycolors.white,
                      fontSize: 18,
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
                    "10",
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
        ),
        Container(
          margin: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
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
                    "متوسط عُمر الذكور",
                    style: TextStyle(
                      color: Mycolors.white,
                      fontSize: 18,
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
                    "30",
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
        ),
        Container(
          margin: EdgeInsets.symmetric(horizontal: 20, vertical: 0),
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
                    "متوسط عُمر الإناث",
                    style: TextStyle(
                      color: Mycolors.white,
                      fontSize: 18,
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
                    "25",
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
        ),
        SizedBox(height: 30),
      ],
    );
  }
}
