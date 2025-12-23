import 'package:flutter/material.dart';
import 'package:sog/Products_card.dart';
import 'package:sog/add_product.dart';
import 'package:sog/my_colors.dart';

class ProductsPage extends StatelessWidget {
  const ProductsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      children: [
        SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(
                    "عدد المنتجات : ",
                    style: TextStyle(
                      color: Mycolors.primary,
                      fontSize: 20,
                      fontFamily: 'DIN',
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "3",
                    style: TextStyle(
                      color: Mycolors.primary,
                      fontSize: 20,
                      fontFamily: 'DIN',
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => AddProduct()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Mycolors.primary,

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(Icons.add, color: Mycolors.white, size: 25),
                    SizedBox(width: 8),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 3.0),
                      child: Text(
                        "اضافة منتج",
                        style: TextStyle(
                          color: Mycolors.white,
                          fontSize: 18,
                          fontFamily: 'DIN',
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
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
                  "ابحث عن منتج",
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
                child: Center(child: Icon(Icons.search, color: Mycolors.white)),
              ),
            ],
          ),
        ),
        SizedBox(height: 20),
        ListView.builder(
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: 3,
          itemBuilder: (context, index) => ProductCard(),
        ),
      ],
    );
  }
}
