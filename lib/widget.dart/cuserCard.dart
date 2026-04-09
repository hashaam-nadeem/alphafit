import 'package:aplhafit/utils/colors.dart';
import 'package:aplhafit/utils/textstyles.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class UserCard extends StatelessWidget {
  var width, height;
  bool showChild = false;
  UserCard({required this.showChild});
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
    return Container(
      margin: EdgeInsets.only(
          bottom: height * .02, left: width * .02, right: width * .02),
      color: cardColor,
      width: width,
      // height: height*.2,
      // padding: EdgeInsets.all(width*.03),
      child: ExpansionTile(
        leading: Container(
          width: width * .15,
          height: height * .1,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            image: DecorationImage(
                image: AssetImage("images/person.png"), fit: BoxFit.fill),
          ),
        ),
        collapsedIconColor: showChild == false ? cardColor : orangeColor,
        iconColor: showChild == false ? cardColor : orangeColor,
        subtitle: Text(
          "Harry’s Fittness Freak Gym",
          style: headingStyle.copyWith(
              fontSize: 12, color: white, fontWeight: FontWeight.w500),
        ),
        title: Text(
          "Richard Son",
          style: headingStyle.copyWith(
              fontSize: 16, color: orangeColor, fontWeight: FontWeight.w500),
        ),
        children: [
          showChild == false
              ? Container()
              : Column(
                  children: [
                    Row(
                      children: [
                        SizedBox(
                          width: width * .045,
                        ),
                        Text(
                          "Do you want to make this user a cleaner?",
                          style: headingStyle.copyWith(
                              fontSize: 12,
                              color: white,
                              fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: height * .02,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Container(
                          width: width * .4,
                          height: height * .06,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(width * .02),
                              color: white),
                          child: Center(
                            child: Text(
                              "Yes",
                              style: headingStyle.copyWith(
                                fontSize: 14,
                                color: orangeColor,
                              ),
                            ),
                          ),
                        ),
                        Container(
                          width: width * .4,
                          height: height * .06,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(width * .02),
                              color: orangeColor),
                          child: Center(
                            child: Text(
                              "Yes",
                              style: headingStyle.copyWith(
                                fontSize: 14,
                                color: white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
        ],
      ),
    );
  }
}
