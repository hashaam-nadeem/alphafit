import 'package:aplhafit/utils/colors.dart';
import 'package:aplhafit/utils/textstyles.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CalendarCard extends StatelessWidget {
  var width, height;
  var index = 0;
  CalendarCard({required this.index});
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(width * .02),
      ),
      color: cardColor,
      child: Padding(
        padding: EdgeInsets.all(width * .02),
        child: Container(
            margin: EdgeInsets.only(
                bottom: height * .02, left: width * .02, right: width * .02),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(width * .02),
              color: cardColor,
            ),
            width: width,
            // height: height*.2,
            
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Gym name",
                      style: headingStyle.copyWith(
                          fontSize: 14,
                          color: white,
                          fontWeight: FontWeight.w700),
                    ),
                    Text(
                      index.isEven ? "claimed" : "claim",
                      style: headingStyle.copyWith(
                          fontSize: 12,
                          color: index.isEven ? greenColor : orangeColor,
                          fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
            SizedBox(
              height: height*.01,
            ),
                  Row(
                  // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        "17 E Monroe, The PalmerhouseHoel/GroundLev, Chicago, IL, 60605",
                        style: headingStyle.copyWith(
                            fontSize: 12,
                            color: white,
                            fontWeight: FontWeight.w500),
                      ),
                    ),
                    
                  ],
                ),
            SizedBox(
              height: height*.01,
            ),
                  Row(
                  // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        "08:00 am",
                        style: headingStyle.copyWith(
                            fontSize: 12,
                            color: white,
                            fontWeight: FontWeight.w500),
                      ),
                    ),
                    
                  ],
                ),
          
              ],
            )),
      ),
    );
  }
}
