import 'package:aplhafit/utils/colors.dart';
import 'package:aplhafit/utils/textstyles.dart';
import 'package:aplhafit/widget.dart/calandarcard.dart';
import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

import 'cuserCard.dart';

class TodayUser extends StatefulWidget
{
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _TodayUser();
  }

}
class _TodayUser extends State<TodayUser>
{
  var width,height;
   var dataSelected;
        CalendarController _calendarController=CalendarController();
         _onDaySelected(
    DateTime day,
  ) {
    print('CALLBACK: _onDaySelected');
    setState(() {
      dataSelected = "${day.year}-${day.month}-${day.day}";
    });
    print(dataSelected);
  }
  @override
  Widget build(BuildContext context) {
      width=MediaQuery.of(context).size.width;
    height=MediaQuery.of(context).size.height;
    // TODO: implement build
    return         Container(
          width: width,
          height: height,
          child: Column(
            children: [
                  SizedBox(
              height: height*.035,
            ),
           
        
          Expanded(
              child: ListView.builder(
                itemCount: 10,
                itemBuilder:(context,int index)
              {
                return CalendarCard(
                  index: index,
                );
              }),
            ),
            ],
          ),
        ); }
  
}