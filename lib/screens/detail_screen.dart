import 'package:flutter/material.dart';
import 'package:navigate_route/providers/data_provider.dart';
import 'package:provider/provider.dart';

class DetailScreen extends StatelessWidget {
  static const routeName = '/detail';

  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    String data = context.watch<DataProvider>().message;
    return Scaffold(
      appBar: AppBar(title:Text('หน้ารายละเอียด')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('$data'),
            ElevatedButton(onPressed: ()
            {
              context.read<DataProvider>().setmessage("ข้อความนี้ส่งมาจาก Detail Page");
              Navigator.pop(context, 'item1 Message returned.');
            },
            child: Text('กลับหน้าหลัก')),
          ],
        ),
      ),
    );
  }
}