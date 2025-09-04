import 'package:flutter/material.dart';
import 'package:navigate_route/screens/detail_screen.dart';
import 'package:navigate_route/screens/third_screen.dart';

class HomeScreen extends StatelessWidget {
  static const routeName = '/';
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('หน้าหลัก')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () async {
                final result = await Navigator.pushNamed(
                  context,
                  DetailScreen.routeName,
                  arguments: {'itemId': 'Item-456','message': 'ข้อมูลผ่าน arguments', },
                );
                print("Get the Value Is : $result");
              },
              child: const Text('ไปรายละเอียด'),
            ),
            ElevatedButton(
              onPressed: () async {
                final result = await Navigator.pushNamed(
                  context,
                  ThirdScreen.routeName,
                  arguments: {'Name': 'Tapanawat Sunanta','StudentId': '66311353', },
                  );
                  print("From The Thrid Is : $result");
              },
              child: const Text('ไปหน้าที่ 3'))
          ],
        ),
      ),
    );
  }
}
