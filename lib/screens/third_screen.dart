import 'package:flutter/material.dart';

class ThirdScreen extends StatelessWidget {
  static const routeName = '/third';
  const ThirdScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as Map<String,String>;
    return Scaffold(
      appBar: AppBar(title: Text('Third')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Name : ${args['Name']}'),
            Text('Studen Id : ${args['StudentId']}'),
            ElevatedButton(onPressed: (){
              Navigator.pop(context, 'Back From Third Screen');
            },
            child: Text('กลับหน้าหลัก')),
          ],
        ),
      ),
    );
  }
}