import 'package:aplhafit/screens.dart/gymdetail.dart';
import 'package:aplhafit/utils/colors.dart';
import 'package:aplhafit/utils/route.dart';
import 'package:aplhafit/utils/textstyles.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class GymCard extends StatelessWidget {
  var width, height;
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
    return GestureDetector(
      onTap: ()
      {
       AppRoutes.push(context, GymDetail()) 
;      },
      child: Container(
        margin: EdgeInsets.only(
            bottom: height * .02, left: width * .02, right: width * .02),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(width * .02),
          color: cardColor,
        ),
        width: width,
        // height: height*.2,
        // padding: EdgeInsets.all(width*.03),
        child: Card(
          elevation: 1,
          color: cardColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(width * .02),
          ),
          child: Row(
            children: [
              Container(
                // margin: EdgeInsets.only(top: height*.03),
                width: width * .4,
                height: height * .2,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(width * .02),
                    image: const DecorationImage(
                        image: AssetImage("images/gymimage.png"),
                        fit: BoxFit.cover)),
              ),
              Expanded(
                child: Container(
                  margin: EdgeInsets.only(left: width * .03),
                  height: height * .2,
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Image.asset(
                            "images/carbon_edit.png",
                            width: width * .12,
                            color: orangeColor,
                            height: height * .04,
                          )
                        ],
                      ),
                      SizedBox(
                        height: height * .04,
                      ),
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              "Harry’s Fittness Freak Gym",
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: headingStyle.copyWith(
                                  fontSize: 16,
                                  color: orangeColor,
                                  fontWeight: FontWeight.w700),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
