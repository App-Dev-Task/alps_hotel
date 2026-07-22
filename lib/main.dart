import 'package:alps_hotel_poc_1/app_ctrl.dart';
import 'package:alps_hotel_poc_1/sceens/home_screen.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await appCtrl.init();

  runApp(MaterialApp(home: HomeScreen()));
}

extension QB on BuildContext {
  Future<dynamic> go(Widget page) =>
      Navigator.push(this, MaterialPageRoute(builder: (context) => page));

  void back() => Navigator.pop(this);

  snack(m) =>
      ScaffoldMessenger.of(this).showSnackBar(SnackBar(content: Text(m)));
}
