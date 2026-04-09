import 'package:aplhafit/admindashboard/booking.dart';
import 'package:aplhafit/admindashboard/gym.dart';
import 'package:aplhafit/admindashboard/users.dart';
import 'package:aplhafit/main.dart';
import 'package:aplhafit/utils/colors.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MainScreen extends StatefulWidget
{
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _MainScreen();
  }
  
}
class _MainScreen extends State<MainScreen>
{
  var width,height;
  var index=0;
   final _pageOptions = [
     Users(),
   Bookings(),
    Gyms(),
    TestinScreen(),
    TestinScreen()
  ];
  final GlobalKey<ScaffoldState> _scaffoldkey = new GlobalKey<ScaffoldState>();
 
  @override
  Widget build(BuildContext context) {
    width=MediaQuery.of(context).size.width;
    height=MediaQuery.of(context).size.height;
    // TODO: implement build
    return Scaffold(
    bottomNavigationBar: AnimatedContainer(
      height: height*.075,
          //color: Theme.of(context).primaryColor,
          duration: Duration(milliseconds: 500),
          //height: isVisible ? 56.0 : 0.0,
          child: Wrap(children: <Widget>[
            BottomNavigationBar(
              backgroundColor: mainColor,
              showSelectedLabels: true,
              showUnselectedLabels: true,
              iconSize: 30.0,
              selectedItemColor: orangeColor,
              unselectedItemColor: white,
              currentIndex: index,
              onTap: (index) {
                setState(() {
                  this.index = index;
                });
              },
              type: BottomNavigationBarType.fixed,
              items: <BottomNavigationBarItem>[
                BottomNavigationBarItem(
                  icon: Padding(
                    padding: EdgeInsets.only(bottom: height*.01),
                    child: Image.asset(
                    "images/dashboard.png",
                    width: 40,
                    height: height*.03,
                    color: index==0?orangeColor:Colors.white,
                  ),
                  ),
                  title: Text(
                    "Dashboard",
                  ),
                ),
                      BottomNavigationBarItem(
                  icon: Padding(
                    padding: EdgeInsets.only(bottom: height*.01),
                    child: Image.asset(
                    "images/booking.png",
                    width: 40,
                    height: height*.03,
                     color: index==1?orangeColor:Colors.white,
                  ),
                  ),
                  title: Text(
                    "Booking",
                  ),
                ),
         
                BottomNavigationBarItem(
                  icon: Padding(
                    padding: EdgeInsets.only(bottom: height*.01),
                    child: Image.asset(
                    "images/gym.png",
                    width: 40,
                   height: height*.03,
                    color: index==2?orangeColor:Colors.white,
                  ),
                  ),
                  title: Text(
                    "Gym",
                  ),
                ),
           BottomNavigationBarItem(
                  icon: Padding(
                    padding: EdgeInsets.only(bottom: height*.01),
                    child: Image.asset(
                    "images/user.png",
                    width: 40,
                    height: height*.03,
                     color: index==3?orangeColor:Colors.white,
                    // color: mainColor,
                  ),
                  ),
                  title: Text(
                    "Users",
                  ),
                ),
           BottomNavigationBarItem(
                  icon: Padding(
                    padding: EdgeInsets.only(bottom: height*.01),
                    child: Image.asset(
                    "images/settings.png",
                    width: 40,
                     height: height*.03,
                    color: index==4?orangeColor:Colors.white,
                  ),
                  ),
                  title: Text(
                    "Settings",
                  ),
                ),
         
              ],
            ),
          ]),
        ),
     body: _pageOptions[index]  
    );
  }
  
}