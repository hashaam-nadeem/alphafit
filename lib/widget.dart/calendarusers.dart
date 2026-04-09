import 'package:aplhafit/utils/colors.dart';
import 'package:aplhafit/utils/textstyles.dart';
import 'package:aplhafit/widget.dart/calandarcard.dart';
import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

import 'cuserCard.dart';
class CalendarUser extends StatefulWidget
{
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _CalendarUser();
  }
  
}
class _CalendarUser extends State<CalendarUser>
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
    return        Container(
          width: width,
          height: height,
          child: Column(
            children: [
                  SizedBox(
              height: height*.02,
            ),
           
        
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                        Container(
                          width: MediaQuery.of(context).size.width * .9,
                          // height: MediaQuery.of(context).size.height * .5,
                          child: TableCalendar(
                            calendarController: _calendarController,
                            startingDayOfWeek: StartingDayOfWeek.monday,
                            calendarStyle: CalendarStyle(
                              selectedColor: lightOrange,
                              weekendStyle: headingStyle.copyWith(
                                color: white,
                                fontSize: 16
                              ),
                              unavailableStyle: headingStyle.copyWith(
                                color: white,
                                fontSize: 16
                              ),
                              outsideWeekendStyle: headingStyle.copyWith(
                                color: orangeColor,
                                fontSize: 16
                              ),
                              weekdayStyle: headingStyle.copyWith(
                                color: white,
                                fontSize: 16
                              ),
                              todayColor: orangeColor,
                              markersColor: orangeColor,
                              outsideDaysVisible: false,
                            ),
                            // daysOfWeekStyle: DaysOfWeekStyle(),
                            headerStyle: HeaderStyle(
                              titleTextStyle: headingStyle.copyWith(
                                color: white,
                                fontSize: 16
                              ),
                            
                              leftChevronIcon: Icon(Icons.chevron_left,color: white,),
                              rightChevronIcon: Icon(Icons.chevron_right,color: white,),
                              formatButtonVisible: false,
                              formatButtonTextStyle: headingStyle.copyWith(
                                color: white,
                                fontSize: 16
                              ),
                              
                              formatButtonDecoration: BoxDecoration(
                                color: Colors.deepOrange[400],
                                borderRadius: BorderRadius.circular(16.0),
                              ),
                            ),
                            onDaySelected: (date, events, holidays) {
                              _onDaySelected(date);
                              // _animationController.forward(from: 0.0);
                            },
                          )),
                
                ],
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
        );
   }
  
}