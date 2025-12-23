// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:sog/my_colors.dart';

class AddProduct extends StatefulWidget {
  const AddProduct({super.key});

  @override
  State<AddProduct> createState() => _AddProductState();
}

class _AddProductState extends State<AddProduct> {
  bool hasColors = false;
  bool hasSizes = false;
  bool hasMeasures = false;

  Set<String> selectedColors = {};
  Set<String> selectedSizes = {};
  Set<String> selectedMeasures = {};

  final List<String> colors = ['أبيض', 'أسود', 'أحمر'];
  final List<String> sizes = ['كبير', 'وسط', 'صغير'];
  final List<String> measures = ['S', 'M', 'L', 'XL'];

  // قائمة الصور (فارغة كبداية)
  List<ImageProvider?> images = [AssetImage("assets/images/slide.png")];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Mycolors.white,
      appBar: AppBar(
        title: Text('إضافة منتج جديد'),
        backgroundColor: Mycolors.white,
        surfaceTintColor: Mycolors.white,
      ),
      body: ListView(
        children: [
          SizedBox(
            height: 220,
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              itemCount: images.length < 10 ? images.length + 1 : 10,
              separatorBuilder: (context, index) => SizedBox(width: 10),
              itemBuilder: (context, index) {
                // إذا كان آخر عنصر وزر الإضافة مسموح
                if (index == images.length && images.length < 10) {
                  return GestureDetector(
                    onTap: () async {
                      // هنا ضع كود اختيار الصورة من المعرض أو الكاميرا
                      // كمثال: images.add(NetworkImage('رابط صورة'));
                      setState(() {
                        images.add(null); // مؤقتاً، ضع صورة حقيقية هنا
                      });
                    },
                    child: Container(
                      width: 180,
                      decoration: BoxDecoration(
                        color: Mycolors.grey.withAlpha(50),
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(color: Mycolors.primary, width: 1),
                      ),
                      child: Center(
                        child: Icon(
                          Icons.add,
                          color: Mycolors.primary,
                          size: 50,
                        ),
                      ),
                    ),
                  );
                } else {
                  return Container(
                    width: 180,
                    decoration: BoxDecoration(
                      color: Mycolors.grey.withAlpha(50),
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Mycolors.primary, width: 1),
                    ),
                    child: images[index] == null
                        ? Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.camera_alt_outlined,
                                color: Mycolors.primary,
                                size: 40,
                              ),
                              SizedBox(height: 10),
                              Text(
                                "إضافة صورة للمنتج",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Mycolors.primary,
                                  fontSize: 16,
                                  fontFamily: 'DIN',
                                ),
                              ),
                              SizedBox(height: 10),
                              Text(
                                "${index + 1}",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Mycolors.primary,
                                  fontSize: 16,
                                  fontFamily: 'DIN',
                                ),
                              ),
                            ],
                          )
                        : ClipRRect(
                            borderRadius: BorderRadius.circular(15),
                            child: Image(
                              image: images[index]!,
                              width: 180,
                              height: 180,
                              fit: BoxFit.cover,
                            ),
                          ),
                  );
                }
              },
            ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              children: [
                TextFormField(
                  decoration: InputDecoration(
                    labelText: "اسم المنتج",
                    labelStyle: TextStyle(
                      color: Mycolors.primary,
                      fontSize: 18,
                      fontFamily: 'DIN',
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Mycolors.primary, width: 1),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Mycolors.primary, width: 2),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Colors.red, width: 2),
                    ),
                    disabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Mycolors.grey, width: 1),
                    ),
                  ),
                ),
                SizedBox(height: 10),
                TextFormField(
                  decoration: InputDecoration(
                    labelText: "وصف المنتج",
                    labelStyle: TextStyle(
                      color: Mycolors.primary,
                      fontSize: 18,
                      fontFamily: 'DIN',
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Mycolors.primary, width: 1),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Mycolors.primary, width: 2),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Colors.red, width: 2),
                    ),
                    disabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Mycolors.grey, width: 1),
                    ),
                  ),
                ),
                SizedBox(height: 10),
                TextFormField(
                  decoration: InputDecoration(
                    labelText: "سعر المنتج",
                    labelStyle: TextStyle(
                      color: Mycolors.primary,
                      fontSize: 18,
                      fontFamily: 'DIN',
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Mycolors.primary, width: 1),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Mycolors.primary, width: 2),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Colors.red, width: 2),
                    ),
                    disabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Mycolors.grey, width: 1),
                    ),
                  ),
                ),
                SizedBox(height: 10),
                TextFormField(
                  decoration: InputDecoration(
                    labelText: "المخزون",
                    labelStyle: TextStyle(
                      color: Mycolors.primary,
                      fontSize: 18,
                      fontFamily: 'DIN',
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Mycolors.primary, width: 1),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Mycolors.primary, width: 2),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Colors.red, width: 2),
                    ),
                    disabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Mycolors.grey, width: 1),
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    Checkbox(
                      checkColor: Mycolors.primary,
                      activeColor: Mycolors.secondary,
                      value: hasColors,
                      onChanged: (value) {
                        setState(() {
                          hasColors = value ?? false;
                          if (!hasColors) selectedColors.clear();
                        });
                      },
                    ),
                    Text(
                      "المنتج فيه الوان؟",
                      style: TextStyle(
                        color: Mycolors.primary,
                        fontSize: 16,
                        fontFamily: 'DIN',
                      ),
                    ),
                  ],
                ),
                if (hasColors)
                  SizedBox(
                    width: double.infinity,
                    child: Wrap(
                      spacing: 8,
                      alignment: WrapAlignment.start,
                      children: colors.map((color) {
                        return ChoiceChip(
                          label: Text(color),
                          selected: selectedColors.contains(color),
                          selectedColor: Mycolors.primary,
                          checkmarkColor: Mycolors.white,
                          onSelected: (selected) {
                            setState(() {
                              if (selected) {
                                selectedColors.add(color);
                              } else {
                                selectedColors.remove(color);
                              }
                            });
                          },
                          labelStyle: TextStyle(
                            color: selectedColors.contains(color)
                                ? Colors.white
                                : Mycolors.primary,
                          ),
                          backgroundColor: Colors.white,
                          side: BorderSide(color: Mycolors.primary),
                        );
                      }).toList(),
                    ),
                  ),
                SizedBox(height: 10),
                Row(
                  children: [
                    Checkbox(
                      checkColor: Mycolors.primary,
                      activeColor: Mycolors.secondary,
                      value: hasSizes,
                      onChanged: (value) {
                        setState(() {
                          hasSizes = value ?? false;
                          if (!hasSizes) selectedSizes.clear();
                        });
                      },
                    ),
                    Text(
                      "المنتج فيه احجام؟",
                      style: TextStyle(
                        color: Mycolors.primary,
                        fontSize: 16,
                        fontFamily: 'DIN',
                      ),
                    ),
                  ],
                ),
                if (hasSizes)
                  SizedBox(
                    width: double.infinity,
                    child: Wrap(
                      spacing: 8,
                      alignment: WrapAlignment.start,

                      children: sizes.map((size) {
                        return ChoiceChip(
                          label: Text(size),
                          selected: selectedSizes.contains(size),
                          checkmarkColor: Mycolors.white,
                          selectedColor: Mycolors.primary,
                          onSelected: (selected) {
                            setState(() {
                              if (selected) {
                                selectedSizes.add(size);
                              } else {
                                selectedSizes.remove(size);
                              }
                            });
                          },
                          labelStyle: TextStyle(
                            color: selectedSizes.contains(size)
                                ? Colors.white
                                : Mycolors.primary,
                          ),
                          backgroundColor: Colors.white,
                          side: BorderSide(color: Mycolors.primary),
                        );
                      }).toList(),
                    ),
                  ),
                SizedBox(height: 10),
                Row(
                  children: [
                    Checkbox(
                      checkColor: Mycolors.primary,
                      activeColor: Mycolors.secondary,
                      value: hasMeasures,
                      onChanged: (value) {
                        setState(() {
                          hasMeasures = value ?? false;
                          if (!hasMeasures) selectedMeasures.clear();
                        });
                      },
                    ),
                    Text(
                      "المنتج فيه قياسات؟",
                      style: TextStyle(
                        color: Mycolors.primary,
                        fontSize: 16,
                        fontFamily: 'DIN',
                      ),
                    ),
                  ],
                ),
                if (hasMeasures)
                  SizedBox(
                    width: double.infinity,
                    child: Wrap(
                      spacing: 8,
                      alignment: WrapAlignment.start,

                      children: measures.map((measure) {
                        return ChoiceChip(
                          label: Text(measure),
                          selected: selectedMeasures.contains(measure),
                          checkmarkColor: Mycolors.white,
                          selectedColor: Mycolors.primary,
                          onSelected: (selected) {
                            setState(() {
                              if (selected) {
                                selectedMeasures.add(measure);
                              } else {
                                selectedMeasures.remove(measure);
                              }
                            });
                          },
                          labelStyle: TextStyle(
                            color: selectedMeasures.contains(measure)
                                ? Colors.white
                                : Mycolors.primary,
                          ),
                          backgroundColor: Colors.white,
                          side: BorderSide(color: Mycolors.primary),
                        );
                      }).toList(),
                    ),
                  ),
              ],
            ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Mycolors.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                padding: EdgeInsets.symmetric(vertical: 15),
              ),
              child: Text(
                "إضافة",
                style: TextStyle(
                  color: Mycolors.white,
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
