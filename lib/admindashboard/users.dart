import 'package:aplhafit/utils/colors.dart';
import 'package:aplhafit/utils/textstyles.dart';
import 'package:aplhafit/widget.dart/cuserCard.dart';
import 'package:flutter/material.dart';

class Users extends StatefulWidget
{
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _Users();
  }
  
}
class _Users extends State<Users>
{
  var index=0;
  var width,height;
  @override
  Widget build(BuildContext context) {
      width=MediaQuery.of(context).size.width;
    height=MediaQuery.of(context).size.height;
    // TODO: implement build
    return Scaffold(
      backgroundColor: mainColor,
      body: 
      
      Container(
        width: width,
        height: height,
        padding: EdgeInsets.all(width*.02),
        child: Column(
          children: [
             SizedBox(
              height: height*.04,
            ),
            Row(
              // mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset("images/notification.png",
                width: width*.12,
                height: height*.04,

                )
              ],
            ),
            SizedBox(
              height: height*.02,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: width*.85,
                  height: height*.08,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(width*.08),
                    color: greyColor,
                    border: Border.all(color: orangeColor,width: 0.3)
                  ),
                  padding: EdgeInsets.all(width*.02),
                  child: TextField(
                    style:  headingStyle.copyWith(
                        fontSize: 16,color: lightGrey,
                        // fontWeight: FontWeight.w500
                      ),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      suffixIcon:Image.asset("images/search.png",
                      // width: width*.06,
                      // fit: BoxFit.fill,
                      // height: height*.01,
                      ),
                      hintText: "Search",
                      hintStyle: headingStyle.copyWith(
                        fontSize: 16,color: lightGrey,
                        // fontWeight: FontWeight.w500
                      )

                    ),
                  ),
                )
              ],
            ),
           
            SizedBox(
              height: height*.02,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                "Users",
                style: headingStyle.copyWith(
                    fontSize: 24, color: white, fontWeight: FontWeight.w700),
              ),
              ],
            ),
            
            Expanded(
              child: ListView.builder(
                itemCount: 10,
                itemBuilder:(context,int index)
              {
                return UserCard(
                  showChild: true,
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
  
}