import 'package:aplhafit/utils/colors.dart';
import 'package:aplhafit/utils/route.dart';
import 'package:aplhafit/utils/textstyles.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_styled_toast/flutter_styled_toast.dart';


class ConstValues {
  // void setsharedpreferencedata(String token, email, password) async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   await prefs.setString("token", token);
  //   await prefs.setString("email", email);
  //   await prefs.setString("password", password);
  // }
}

loginDialog(BuildContext context) {
  showDialog(
      context: context,
      builder:(context)=> AlertDialog(
        backgroundColor: Colors.transparent,
        // shape: RoundedRectangleBorder(
        //     borderRadius: BorderRadius.all(Radius.circular(15.0))),
        contentPadding: EdgeInsets.only(top: 10.0),
        content: Container(
            width: MediaQuery.of(context).size.width * .7,
            height: MediaQuery.of(context).size.height * .3,
            child: Stack(
              children: [
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    width: MediaQuery.of(context).size.width * .7,
                    height: MediaQuery.of(context).size.height * .25,
                    color: Colors.white,
                    padding:
                        EdgeInsets.all(MediaQuery.of(context).size.width * .02),
                    child: Column(
                      children: [
                        SizedBox(
                          height: MediaQuery.of(context).size.height * .04,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Flexible(
                              child: Text(
                                "You must be logged in to use this feature. Joining our community of animal lovers is quick and free",
                                textAlign: TextAlign.center,
                                maxLines: 4,
                                style: headingStyle.copyWith(
                                    fontSize: 14, color: Colors.black),
                              ),
                            )
                          ],
                        ),
                        SizedBox(
                          height: MediaQuery.of(context).size.height * .03,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            GestureDetector(
                              onTap: () {
                                AppRoutes.pop(context);
                                // AppRoutes.push(context, LoginScreen(
                                //   screen: 0,
                                // ));
                              },
                              child: Container(
                                  height:
                                      MediaQuery.of(context).size.height * .06,
                                  width:
                                      MediaQuery.of(context).size.width * .25,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(
                                          MediaQuery.of(context).size.width *
                                              .02),
                                      color: blue),
                                  child: Center(
                                    child: Text(
                                      "Login",
                                      textAlign: TextAlign.center,
                                      style: headingStyle.copyWith(
                                          fontSize: 16, color: Colors.white),
                                    ),
                                  )),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                         Align(
                  alignment: Alignment.topCenter,
                  child: Container(
                    width: MediaQuery.of(context).size.width * .2,
                    height: MediaQuery.of(context).size.height * .1,
                    
                    decoration:
                        BoxDecoration(shape: BoxShape.circle, 
                        image: DecorationImage(
                          image: AssetImage("images/logo.png"),fit: BoxFit.fill
                        ),
                        color: blue),
                    
                  ),
                ),
       
              ],
            )),
      ));

}

showCustomAlertDialog(BuildContext context, String message) {
   print("messaageeeeeeeeee: $message");
    

    //  showDialog(
    //   context: context,
    //  builder: (context ) => new AlertDialog(
    //     backgroundColor: Colors.transparent,
    //     // shape: RoundedRectangleBorder(
    //     //     borderRadius: BorderRadius.all(Radius.circular(15.0))),
    //     contentPadding: EdgeInsets.only(top: 10.0),
    //     content: CustomDialog(
    //       message: message,
    //     ),
    //     // content: Container(
    //     //     width: MediaQuery.of(context).size.width * .55,
    //     //     height: MediaQuery.of(context).size.height * .25,
    //     //     child: Stack(
    //     //       children: [
    //     //         Align(
    //     //           alignment: Alignment.bottomCenter,
    //     //           child: Container(
    //     //             width: MediaQuery.of(context).size.width * .55,
    //     //             height: MediaQuery.of(context).size.height * .2,
                   
    //     //             decoration: BoxDecoration(
    //     //                color: Colors.white,
    //     //               borderRadius: BorderRadius.circular(MediaQuery.of(context).size.width * .02)
    //     //             ),
    //     //             padding:
    //     //                 EdgeInsets.all(MediaQuery.of(context).size.width * .02),
    //     //             child: Column(
    //     //               children: [
    //     //                 SizedBox(
    //     //                   height: MediaQuery.of(context).size.height * .04,
    //     //                 ),
    //     //                 Row(
    //     //                   mainAxisAlignment: MainAxisAlignment.center,
    //     //                   children: [
    //     //                     Text(
    //     //                       "$message",
    //     //                       textAlign: TextAlign.center,
    //     //                       // maxLines: 3,
    //     //                       style: headingStyle.copyWith(
    //     //                           fontSize: 12, color: Colors.black),
    //     //                     )
    //     //                   ],
    //     //                 ),
    //     //                 SizedBox(
    //     //                   height: MediaQuery.of(context).size.height * .013,
    //     //                 ),
    //     //                 Row(
    //     //                   mainAxisAlignment: MainAxisAlignment.center,
    //     //                   children: [
    //     //                     GestureDetector(
    //     //                       onTap: () {
    //     //                         AppRoutes.pop(context);
    //     //                         // AppRoutes.push(context, LoginScreen());
    //     //                       },
    //     //                       child: Container(
    //     //                           height:
    //     //                               MediaQuery.of(context).size.height * .06,
    //     //                           width:
    //     //                               MediaQuery.of(context).size.width * .25,
    //     //                           decoration: BoxDecoration(
    //     //                               borderRadius: BorderRadius.circular(
    //     //                                   MediaQuery.of(context).size.width *
    //     //                                       .02),
    //     //                               color: blue),
    //     //                           child: Center(
    //     //                             child: Text(
    //     //                               "ok",
    //     //                               textAlign: TextAlign.center,
    //     //                               style: headingStyle.copyWith(
    //     //                                   fontSize: 16, color: Colors.white),
    //     //                             ),
    //     //                           )),
    //     //                     ),
    //     //                   ],
    //     //                 ),
    //     //               ],
    //     //             ),
    //     //           ),
    //     //         ),
    //     //         Align(
    //     //           alignment: Alignment.topCenter,
    //     //           child: Container(
    //     //             width: MediaQuery.of(context).size.width * .2,
    //     //             height: MediaQuery.of(context).size.height * .1,
                    
    //     //             decoration:
    //     //                 BoxDecoration(shape: BoxShape.circle, 
    //     //                 image: DecorationImage(
    //     //                   image: AssetImage("images/logo.png"),fit: BoxFit.fill
    //     //                 ),
    //     //                 color: blue),
                    
    //     //           ),
    //     //         ),
    //     //       ],
    //     //     )),
     
    //   ));

  //  showToast(
  //   '$message',
  //   context: context,
  //   animation: StyledToastAnimation.slideFromTop,
  //   backgroundColor: Colors.blue,
  //   dismissOtherToast: true,
  //   position: StyledToastPosition.top,
  // );
}

// Future<void> showAlertDialog(BuildContext context, message) async {
//   return showDialog<void>(
//     context: context,
//     barrierDismissible: true, // user must tap button!
//     builder: (BuildContext context) {
//       return AlertDialog(
//         backgroundColor: Colors.black.withOpacity(0.3),
//         title: Text('Message'),
//         content: Text('$message!'),
//         actions: <Widget>[
//           InkWell(onTap: () {
//             Navigator.pop(context);
//           },child: Text('Ok')),
//         ],
//       );
//     },
//   );
// }
