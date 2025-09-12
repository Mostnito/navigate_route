import 'package:flutter/material.dart';
import 'package:navigate_route/providers/data_provider.dart';
import 'package:provider/provider.dart';
class ThirdScreen extends StatelessWidget {
  static const routeName = '/third';
  const ThirdScreen({super.key});

  @override
  Widget build(BuildContext context) {
    String data = context.watch<DataProvider>().message;
    return Scaffold(
      appBar: AppBar(title: Text('Third')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('$data'),
           ElevatedButton(onPressed: ()
            {
              context.read<DataProvider>().setmessage("ข้อความนี้ส่งมาจาก Third Page");
              Navigator.pop(context, 'Back from third screen');
            },
            child: Text('กลับหน้าหลัก')),
          ],
        ),
      ),
    );
  }
}