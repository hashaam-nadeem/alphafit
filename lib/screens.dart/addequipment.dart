import 'package:aplhafit/utils/colors.dart';
import 'package:aplhafit/utils/route.dart';
import 'package:aplhafit/utils/textstyles.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class AddEquipment extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _AddEquipment();
  }
}

class _AddEquipment extends State<AddEquipment> {
  var width, height;
  // ignore: deprecated_member_use
  List<String> selected=[];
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
              height: height * .02,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () {
                    AppRoutes.pop(context);
                  },
                  child: Container(
                    margin:
                        EdgeInsets.only(top: height * .03, left: width * .02),
                    width: width * .12,
                    height: height * .08,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle, color: orangeColor),
                    child: Center(
                        child: Icon(
                      Icons.arrow_back,
                      color: white,
                    )),
                  ),
                ),
                Text(
                  "Equipments",
                  style: headingStyle.copyWith(
                      fontSize: 18,
                      height: height * .0045,
                      color: white,
                      fontWeight: FontWeight.w700),
                ),
                Container(
                  width: width * .12,
                )
              ],
            ),
            Expanded(
                child: ListView.builder(
                    itemCount: 6,
                    itemBuilder: (context, int index) {
                      return Container(
                        width: width * .9,
                        // height: eh,
                        padding: EdgeInsets.all(width * .03),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      margin:
                                          EdgeInsets.only(right: width * .02),
                                      width: width * .23,
                                      height: height * .1,
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              width * .02),
                                          color: cardColor),
                                      child: Center(
                                        child: Image.asset("images/dumble.png",
                                            width: width * .15,
                                            color: orangeColor,
                                            fit: BoxFit.contain,
                                            height: height * .08),
                                      ),
                                    ),
                                    Text(
                                      "Text text",
                                      style: headingStyle.copyWith(
                                          fontSize: 14,
                                          color: greyColor,
                                          fontWeight: FontWeight.w700),
                                    ),
                                  ],
                                ),
                                InkWell(
                                  onTap: ()
                                  {
                                    if(selected.isEmpty)
                                    {
                                      setState(() {
                                        selected.add(index.toString());
                                      });
                                    }
                                    else if(selected.contains(index.toString()))
                                    {
                                      setState(() {
                                        selected.remove(index.toString());
                                      });
                                    }
                                    else{
                                      setState(() {
                                        selected.add(index.toString());
                                      });
                                    }
                                  },
                                  splashColor: mainColor,
                                  child: Container(
                                    margin: EdgeInsets.only(right: width * .02),
                                    width: width * .08,
                                    height: height * .04,
                                    decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(width * .02),
                                        color: 
                                        selected.contains(index.toString())?
                                        orangeColor:lightGrey),
                                    child: Center(
                                      child: Icon(Icons.done, color: cardColor),
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ],
                        ),
                      );
                    }))
          ],
        ),
      ),
    );
  }
}
