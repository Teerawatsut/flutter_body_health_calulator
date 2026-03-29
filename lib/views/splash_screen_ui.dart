import 'package:flutter/material.dart';
import 'package:flutter_body_health_calculetor_app/views/home_ui.dart';

class splashscreenui extends StatefulWidget {
  const splashscreenui({super.key});

  @override
  State<splashscreenui> createState() => _splashscreenuiState();
}

class _splashscreenuiState extends State<splashscreenui> {
  @override
  void initState() {
    // หน่วงเวลาหน้าจอสามวินาทีแล้วเปลี่ยนไปหน้า Home ui แบบย้อนกลับไม่ได้
    Future.delayed(
        // เวลาที่จะหน่วง
        Duration(seconds: 3),

        // เวลาที่หน่วงแล้วทำอะไร
        () {
      //เปิดไป Home แบบย้อนกลับไม่ได้
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: ((context) => HomeUi()),
        ),
      );
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepOrange,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/logo.png',
              width: 150,
              height: 150,
              fit: BoxFit.cover,
            ),
            Text(
              'Body Health Calculator',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text('2026 All right reserved.'),
            Text('Create by Noomzzz'),
            SizedBox(height: 40),
            CircularProgressIndicator(
              color:Colors.white,
            )
          ],
        ),
      ),
    );
  }
}
