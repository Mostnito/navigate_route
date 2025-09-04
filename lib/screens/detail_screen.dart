import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  static const routeName = '/detail';

  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as Map<String,String>;
    return Scaffold(
      appBar: AppBar(title:Text('หน้ารายละเอียด')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('ItemId: ${args['itemId']}'),
            Text('Detail: ${args['message']}'),
            ElevatedButton(onPressed: (){
              Navigator.pop(context, 'item1 Message returned.');
            },
            child: Text('กลับหน้าหลัก')),
          ],
        ),
      ),
    );
  }
}