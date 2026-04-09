import 'package:aplhafit/utils/colors.dart';
import 'package:aplhafit/utils/textstyles.dart';
import 'package:aplhafit/widget.dart/gymcard.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class Gyms extends StatefulWidget
{
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _Gyms();
  }
  
}
class _Gyms extends State<Gyms>
{
  var width,height;
  @override
  Widget build(BuildContext context) {
        width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
    // TODO: implement build
    return Scaffold(
      backgroundColor: mainColor,
      body: Container(
        width: width,
        height: height,
        child: Column(
          children: [
                SizedBox(
              height: height*.04,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset("images/notification.png",
                width: width*.12,
                height: height*.04,

                ),
                Text(
            "Gyms",
            style: headingStyle.copyWith(
                fontSize: 18, color: white, fontWeight: FontWeight.w700),
          ),
          Container()
              ],
            ),

            Expanded(
              child: ListView.builder(
                itemCount: 10,
                itemBuilder:(context,int index)
              {
                return GymCard();
              }),
            ),
        
          ],
        ),
      ),
    );
  }
  
}