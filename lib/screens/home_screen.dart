import 'package:flutter/material.dart';
import 'package:navigate_route/providers/data_provider.dart';
import 'package:navigate_route/screens/detail_screen.dart';
import 'package:navigate_route/screens/third_screen.dart';
import 'package:provider/provider.dart';


class HomeScreen extends StatelessWidget {
  static const routeName = '/';
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    String data = context.watch<DataProvider>().message;
    return Scaffold(
      appBar: AppBar(title: const Text('หน้าหลัก')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('$data'),
            ElevatedButton(
              onPressed: () async {
                context.read<DataProvider>().setmessage("ข้อความนี้ส่งมาจาก Home Page");
                final result = await Navigator.pushNamed(
                  context,
                  DetailScreen.routeName,
                );
                print("Get the Value Is : $result");
              },
              child: const Text('ไปรายละเอียด (Provider Button HomeWork)'),
            ),
            ElevatedButton(
              onPressed: () async {
                context.read<DataProvider>().setmessage("ข้อความนี้ส่งมาจาก Home Page");
                final result = await Navigator.pushNamed(
                  context,
                  ThirdScreen.routeName,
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
