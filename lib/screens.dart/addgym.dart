import 'package:aplhafit/admindashboard/dashboard.dart';
import 'package:aplhafit/screens.dart/addequipment.dart';
import 'package:aplhafit/utils/colors.dart';
import 'package:aplhafit/utils/route.dart';
import 'package:aplhafit/utils/textstyles.dart';
import 'package:aplhafit/widget.dart/customtextfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:image_picker/image_picker.dart';

class AddGym extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _AddGym();
  }
}

class _AddGym extends State<AddGym> {
  var width, height;
  var image;
  TextEditingController name = TextEditingController();
  TextEditingController location = TextEditingController();
  TextEditingController opening = TextEditingController();
  TextEditingController closing = TextEditingController();
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: mainColor,
      bottomNavigationBar: GestureDetector(
        onTap: () {
          AppRoutes.makeFirst(context, MainScreen());
        },
        child: Container(
          width: width,
          height: height * .06,
          margin: EdgeInsets.only(
              bottom: height * .02, left: width * .06, right: width * .06),
          decoration: BoxDecoration(
              color: orangeColor,
              borderRadius: BorderRadius.circular(width * .02)),
          child: Center(
            child: Text(
              "Done",
              style: headingStyle.copyWith(
                color: white,
                fontSize: 16,
              ),
            ),
          ),
        ),
      ),
      body: Container(
        width: width,
        height: height,
        padding: EdgeInsets.all(width * .02),
        child: SingleChildScrollView(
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
                    "Add Gym",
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
              SizedBox(
                height: height * .02,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () async {
                      //  final picker = ImagePicker();
                      await ImagePicker.pickImage(
                        source: ImageSource.gallery,
                        imageQuality: 70,
                      ).then((value) {
                        if (value == null) {
                        } else {
                          setState(() {
                            image = value;
                          });
                        }
                      });
                    },
                    child: Container(
                      width: width * .9,
                      height: height * .15,
                      decoration: BoxDecoration(
                        color: cardColor,
                        borderRadius: BorderRadius.circular(
                            MediaQuery.of(context).size.width * .03),
                      ),
                      child: image == null
                          ? Center(
                              child: Icon(Icons.image,
                                  color: greyColor, size: height * .1),
                            )
                          : Image.file(
                              image,
                              width: width * .9,
                              fit: BoxFit.contain,
                              height: height * .18,
                            ),
                    ),
                  )
                ],
              ),
              SizedBox(
                height: height * .02,
              ),
              fields("Gym Name", "Harry’s Fittness Freak Gym", name),
              fields("Location", "17 E Monroe, The PalmerhouseHoe", name),
              fields("Opening time", "08 : 00 am", name),
              fields("Closing time", "05 : 00 pm", name),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: width * .5,
                    height: height * .08,
                    child: ListTile(
                      onTap: () {
                        AppRoutes.push(context, AddEquipment());
                      },
                      title: Text(
                        "Choose equipments",
                        style: headingStyle.copyWith(
                            fontSize: 14,
                            color: orangeColor,
                            fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                  Icon(Icons.arrow_forward_ios, color: orangeColor),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget fields(title, hint, _controller) {
    return Column(
      children: [
        Row(
          children: [
            SizedBox(
              width: width * .04,
            ),
            Text(
              "$title",
              style: headingStyle.copyWith(
                  fontSize: 14, color: greyColor, fontWeight: FontWeight.w700),
            ),
          ],
        ),
        SizedBox(
          height: height * .02,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomTextField(
              controller: name,
              pass: false,
              width: width * .9,
              number: false,
              keyboardTypenumeric: false,
              title: "$hint",
              height: height * 06,
            ),
          ],
        ),
        SizedBox(
          height: height * .02,
        ),
      ],
    );
  }
}
