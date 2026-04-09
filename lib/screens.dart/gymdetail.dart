import 'package:aplhafit/utils/colors.dart';
import 'package:aplhafit/utils/route.dart';
import 'package:aplhafit/utils/textstyles.dart';
import 'package:aplhafit/widget.dart/cuserCard.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'addgym.dart';

class GymDetail extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _GymDetail();
  }
}

class _GymDetail extends State<GymDetail> {
  var width, height;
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
        // padding: EdgeInsets.all(value),
        child: Column(
          children: [
            Expanded(
                child: CustomScrollView(
              slivers: [
                
                SliverToBoxAdapter(
                  child: Container(
                    margin: EdgeInsets.only(bottom: height*.02),
                    width: width,
                    height: height * .43,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage("images/detailBackground.png"),
                        fit: BoxFit.fill,
                        colorFilter: ColorFilter.mode(
                            Colors.black.withOpacity(0.3), BlendMode.darken),
                      ),
                    ),
                    child: Stack(
                      children: [
                        Align(
                          alignment: Alignment.topCenter,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  AppRoutes.pop(context);
                                },
                                child: Container(
                                  margin: EdgeInsets.only(
                                      top: height * .03, left: width * .02),
                                  width: width * .12,
                                  height: height * .08,
                                  decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: orangeColor),
                                  child: Center(
                                      child: Icon(
                                    Icons.arrow_back,
                                    color: white,
                                  )),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  AppRoutes.push(context,AddGym());
                                },
                                child: Container(
                                  margin: EdgeInsets.only(
                                      top: height * .03, right: width * .02),
                                  width: width * .12,
                                  height: height * .08,
                                  decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: orangeColor),
                                  child: Center(
                                    child: Image.asset(
                                      "images/carbon_edit.png",
                                      width: width * .12,
                                      height: height * .04,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Align(
                          alignment: Alignment.topCenter,
                          child: Padding(
                            padding: EdgeInsets.only(top: height * .1),
                            child: Text(
                              "Harry’s Fittness\nFreak Gym",
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: headingStyle.copyWith(
                                  fontSize: 25,
                                  color: orangeColor,
                                  fontWeight: FontWeight.w800),
                            ),
                          ),
                        ),
                        Align(
                          alignment: Alignment.topCenter,
                          child: Padding(
                            padding: EdgeInsets.only(top: height * .22),
                            child: Text(
                              "Here you can find best trainers and equipments",
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: headingStyle.copyWith(
                                  fontSize: 14,
                                  color: white,
                                  fontWeight: FontWeight.w500),
                            ),
                          ),
                        ),
                        Align(
                          alignment: Alignment.center,
                          child: Padding(
                            padding: EdgeInsets.only(top: height * .15),
                            child: Text(
                              "Location",
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: headingStyle.copyWith(
                                  fontSize: 14,
                                  color: orangeColor,
                                  fontWeight: FontWeight.w500),
                            ),
                          ),
                        ),
                        Align(
                          alignment: Alignment.bottomCenter,
                          child: Padding(
                            padding: EdgeInsets.only(bottom: height * .04),
                            child: Text(
                              "17 E Monroe, The PalmerhouseHoel/GroundLev,Chicago, IL, 60605",
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: headingStyle.copyWith(
                                  fontSize: 14,
                                  color: white,
                                  fontWeight: FontWeight.w500),
                            ),
                          ),
                        )
                       , Align(
                          alignment: Alignment.bottomCenter,
                          child: Padding(
                            padding: EdgeInsets.only(bottom: height * .01),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Text(
                              "opening Time: ",
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: headingStyle.copyWith(
                                  fontSize: 14,
                                  color: orangeColor,
                                  fontWeight: FontWeight.w500),
                            ),
                            Text(
                              "6:00 am",
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: headingStyle.copyWith(
                                  fontSize: 14,
                                  color: white,
                                  fontWeight: FontWeight.w500),
                            ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Text(
                              "closing Time: ",
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: headingStyle.copyWith(
                                  fontSize: 14,
                                  color: orangeColor,
                                  fontWeight: FontWeight.w500),
                            ),
                            Text(
                              "6:00 pm",
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: headingStyle.copyWith(
                                  fontSize: 14,
                                  color: white,
                                  fontWeight: FontWeight.w500),
                            ),
                                  ],
                                ),
                            
                              ],
                            ),
                          ),
                        )
                
                      ],
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Center(
                    child: Text(
                              "Upcoming Trainees",
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: headingStyle.copyWith(
                                  fontSize: 18,
                                  color: white,
                                  fontWeight: FontWeight.w700),
                            ),
                  ),
                ),
                SliverList(

                        delegate: SliverChildBuilderDelegate((context, int ind) {
                          return UserCard(
                            showChild: false,
                          );
                        }, childCount:10 ),
                      )
              ],
            ))
          ],
        ),
      ),
    );
  }
}
