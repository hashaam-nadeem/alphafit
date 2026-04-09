import 'package:aplhafit/utils/colors.dart';
import 'package:aplhafit/utils/textstyles.dart';
import 'package:aplhafit/widget.dart/calandarcard.dart';
import 'package:aplhafit/widget.dart/calendarusers.dart';
import 'package:aplhafit/widget.dart/todayusers.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class Bookings extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _Bookings();
  }
}

class _Bookings extends State<Bookings> {
  var width, height;

  var index = 0;
  @override
  Widget build(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
    // TODO: implement build
    return Scaffold(
        backgroundColor: mainColor,
        appBar: AppBar(
          backgroundColor: mainColor,
          title: Text(
            "Calander",
            style: headingStyle.copyWith(
                fontSize: 18, color: white, fontWeight: FontWeight.w700),
          ),
          centerTitle: true,
          elevation: 0,
          automaticallyImplyLeading: false,
          actions: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                index == 0
                    ? GestureDetector(
                        onTap: () {
                          print("index: $index");
                          setState(() {
                            if (index == 0) {
                              index = 1;
                            } else {
                              index = 0;
                            }
                          });
                        },
                        child: Image.asset(
                          "images/cil_list.png",
                          width: width * .12,
                          color: orangeColor,
                          height: height * .04,
                        ),
                      )
                    : GestureDetector(
                        onTap: () {
                          print("index: $index");
                          setState(() {
                            if (index == 0) {
                              index = 1;
                            } else {
                              index = 0;
                            }
                          });
                        },
                        child: Image.asset(
                          "images/booking.png",
                          color: orangeColor,
                          width: width * .12,
                          height: height * .04,
                        ),
                      )
              ],
            ),
          ],
        ),
        body: IndexedStack(
          index: index == 0 ? 0 : 1,
          children: [
            CalendarUser(),
            TodayUser(),
          ],
        ));
  }
}
