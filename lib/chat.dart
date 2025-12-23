import 'package:flutter/material.dart';
import 'package:sog/my_colors.dart';

class Chat extends StatefulWidget {
  const Chat({super.key});

  @override
  State<Chat> createState() => _ChatState();
}

class _ChatState extends State<Chat> {
  final TextEditingController _controller = TextEditingController();
  final List<Map<String, dynamic>> messages = [
    {'text': 'مرحبا! كيف يمكنني مساعدتك؟', 'isMe': false},
    {'text': 'أحتاج إلى بعض المعلومات.', 'isMe': true},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.only(top: 50),
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/Chat_bg.jpg"),
            opacity: 0.1,
            fit: BoxFit.cover,
          ),
          color: Mycolors.white,
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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
                    Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: Icon(Icons.arrow_back_ios_new_rounded),
                        ),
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
                    Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              "اخر ضهور قبل 5 دقائق",
                              textDirection: TextDirection.ltr,
                              style: TextStyle(
                                color: Mycolors.primary,
                                fontSize: 14,
                                fontFamily: 'DIN',
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              "#000000",
                              style: TextStyle(
                                color: Mycolors.primary,
                                fontSize: 18,
                                fontFamily: 'DIN',
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(width: 5),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.only(top: 10, bottom: 10),
                reverse: true,
                itemCount: messages.length,
                itemBuilder: (context, index) {
                  final message = messages[messages.length - 1 - index];
                  final isMe = message['isMe'] as bool;
                  return Align(
                    alignment: isMe
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Container(
                      margin: EdgeInsets.symmetric(vertical: 4, horizontal: 16),
                      padding: EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 16,
                      ),
                      decoration: BoxDecoration(
                        color: isMe ? Mycolors.primary : Mycolors.secondary,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        message['text'] as String,
                        style: TextStyle(
                          color: !isMe ? Mycolors.black : Mycolors.white,
                          fontFamily: 'DIN',
                          fontSize: 16,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            AnimatedContainer(
              height: MediaQuery.of(context).viewInsets.bottom > 0 ? 80 : 110,
              duration: const Duration(milliseconds: 300),
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom > 0 ? 0 : 30,
              ),
              decoration: BoxDecoration(
                color: Mycolors.white,
                border: Border(
                  top: BorderSide(color: Mycolors.primary, width: 1),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 50,
                        child: TextField(
                          controller: _controller,
                          decoration: InputDecoration(
                            hintText: 'اكتب رسالة...',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide(color: Mycolors.primary),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide(
                                color: Mycolors.primary,
                                width: 2,
                              ),
                            ),
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    SizedBox(
                      width: 50,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          final text = _controller.text.trim();
                          if (text.isNotEmpty) {
                            setState(() {
                              messages.add({'text': text, 'isMe': true});
                              _controller.clear();
                            });
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Mycolors.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          padding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                        ),
                        child: Icon(Icons.send, color: Mycolors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
