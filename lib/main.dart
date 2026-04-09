// ignore_for_file: prefer_const_constructors
// @dart=2.9
import 'package:aplhafit/admindashboard/dashboard.dart';
import 'package:aplhafit/utils/colors.dart';
import 'package:flutter/material.dart';

void main() {
  // 
  runApp( MyApp());
}

class MyApp extends StatelessWidget {
   MyApp({Key key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // title: 'Flutter Demo',
      theme: ThemeData(
        primaryColor: mainColor,
       
      ),
      home:  MainScreen(),
    );
  }
}
class TestinScreen extends StatefulWidget
{
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _TestinScreen();
  }
  
}
class _TestinScreen extends State<TestinScreen>
{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      body: Center(
        // ignore: prefer_const_constructors
        child: Text("testing screen"),
      ),
    );
  }
  
}
