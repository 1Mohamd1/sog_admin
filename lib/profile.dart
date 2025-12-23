// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
// import 'package:shimmer/shimmer.dart';
import 'package:sog/my_colors.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  // bool _isLoading = true;
  bool _logoutWarningShown = false;

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const ScrollPhysics(),
      padding: const EdgeInsets.all(22.0),
      children: [
        Container(
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: const Color(0xFFFAFAFA),
            borderRadius: BorderRadius.circular(20.0),
            boxShadow: [
              BoxShadow(
                color: Mycolors.grey.withOpacity(0.2),
                blurRadius: 10.0,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            children: [
              // _isLoading
              //     ? Shimmer.fromColors(
              //         baseColor: Colors.grey[300]!,
              //         highlightColor: Colors.grey[100]!,
              //         child: Row(
              //           children: [
              //             Container(
              //               width: 70,
              //               height: 70,
              //               decoration: BoxDecoration(
              //                 color: Colors.white,
              //                 borderRadius: BorderRadius.circular(35),
              //               ),
              //             ),
              //             const SizedBox(width: 16.0),
              //             Column(
              //               crossAxisAlignment: CrossAxisAlignment.start,
              //               children: [
              //                 Container(
              //                   width: 120,
              //                   height: 22,
              //                   color: Colors.white,
              //                 ),
              //                 const SizedBox(height: 8),
              //                 Container(
              //                   width: 80,
              //                   height: 14,
              //                   color: Colors.white,
              //                 ),
              //               ],
              //             ),
              //           ],
              //         ),
              //       )
              //     :
              Row(
                children: [
                  Image.asset("assets/images/profile.png", width: 70),
                  const SizedBox(width: 16.0),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "اسم المستخدم",
                        style: TextStyle(
                          fontSize: 22.0,
                          color: Mycolors.black,
                          fontFamily: 'DIN',
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "رقم الهاتف 077",
                        style: TextStyle(fontSize: 14.0, color: Mycolors.black),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Container(
          margin: const EdgeInsets.only(bottom: 20.0),
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: const Color(0xFFFAFAFA),
            borderRadius: BorderRadius.circular(20.0),
            boxShadow: [
              BoxShadow(
                color: Mycolors.grey.withOpacity(0.2),
                blurRadius: 10.0,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ListTile(
                leading: Image.asset("assets/icons/profile2.png", scale: 2),
                title: Text("المستخدمون بالمتجر"),
                onTap: () {
                  // Navigator.push(
                  //   context,
                  //   MaterialPageRoute(
                  //     builder: (context) => const EditProfile(),
                  //   ),
                  // );
                },
                trailing: Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: Mycolors.grey,
                ),
              ),
              Divider(color: const Color(0xFFE4E4E4)),
              ListTile(
                leading: Image.asset("assets/icons/bill.png", scale: 2),
                title: Text("الإشعارات"),
                onTap: () {
                  // Navigate to profile edit page
                },
                trailing: Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: Mycolors.grey,
                ),
              ),
              Divider(color: const Color(0xFFE4E4E4)),
              ListTile(
                leading: Image.asset("assets/icons/ad.png", scale: 4),
                title: Text("الأعلانات"),
                onTap: () {
                  // Navigate to profile edit page
                },
                trailing: Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: Mycolors.grey,
                ),
              ),
            ],
          ),
        ),
        Container(
          margin: const EdgeInsets.only(bottom: 20.0),
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: const Color(0xFFFAFAFA),
            borderRadius: BorderRadius.circular(20.0),
            boxShadow: [
              BoxShadow(
                color: Mycolors.grey.withOpacity(0.2),
                blurRadius: 10.0,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ListTile(
                leading: Image.asset("assets/icons/vouchers.png", scale: 2),
                title: Text("قسائم"),
                onTap: () {
                  // Navigate to profile edit page
                },
                trailing: Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: Mycolors.grey,
                ),
              ),
            ],
          ),
        ),
        Container(
          margin: const EdgeInsets.only(bottom: 20.0),
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: const Color(0xFFFAFAFA),
            borderRadius: BorderRadius.circular(20.0),
            boxShadow: [
              BoxShadow(
                color: Mycolors.grey.withOpacity(0.2),
                blurRadius: 10.0,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ListTile(
                leading: Image.asset("assets/icons/faq.png", scale: 2),
                title: Text("اسئلة شائعة"),
                onTap: () {
                  // Navigate to help center
                },
                trailing: Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: Mycolors.grey,
                ),
              ),
              Divider(color: const Color(0xFFE4E4E4)),
              ListTile(
                leading: Image.asset("assets/icons/help.png", scale: 2),
                title: Text("مركز المساعدة"),
                onTap: () {
                  // Navigate to help center
                },
                trailing: Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: Mycolors.grey,
                ),
              ),
              Divider(color: const Color(0xFFE4E4E4)),
              ListTile(
                leading: Image.asset("assets/icons/langugeg.png", scale: 2),
                title: Text("اللغة"),
                onTap: () {
                  // Navigate to profile edit page
                },
                trailing: Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: Mycolors.grey,
                ),
              ),
            ],
          ),
        ),
        Container(
          margin: const EdgeInsets.only(bottom: 40.0),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: Mycolors.errorText,
            borderRadius: BorderRadius.circular(20.0),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFFF0000).withOpacity(0.2),
                blurRadius: 10.0,
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ListTile(
                leading: Icon(Icons.output_rounded, color: Mycolors.white),
                title: Text(
                  "تسجيل الخروج",
                  style: TextStyle(
                    color: Mycolors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onTap: () async {
                  // Show a warning message and require double tap to confirm logout
                  if (_logoutWarningShown != true) {
                    // Reset the warning after 3 seconds if user doesn't confirm
                    Future.delayed(const Duration(seconds: 5), () {
                      if (mounted) {
                        setState(() {
                          _logoutWarningShown = false;
                        });
                      }
                    });
                    setState(() {
                      _logoutWarningShown = true;
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        dismissDirection: DismissDirection.horizontal,
                        content: Text(
                          'اضغط مرة أخرى لتأكيد تسجيل الخروج',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        backgroundColor: Mycolors.errorText,
                        duration: Duration(seconds: 5),
                      ),
                    );
                    return;
                  }
                },
                trailing: Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: Mycolors.white,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
