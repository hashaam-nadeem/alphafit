// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:tiktok_clone/utils/colors.dart';
// import 'package:tiktok_clone/utils/route.dart';
// import 'package:tiktok_clone/utils/textstyles.dart';

// class CustomDialog extends StatelessWidget
// {
//   CustomDialog({@required this.message});
//   var message;
//   @override
//   Widget build(BuildContext context) {
//     // TODO: implement build
//     return   Container(
//             width: MediaQuery.of(context).size.width * .55,
//             height: MediaQuery.of(context).size.height * .25,
//             child: Stack(
//               children: [
//                 Align(
//                   alignment: Alignment.bottomCenter,
//                   child: Container(
//                     width: MediaQuery.of(context).size.width * .55,
//                     height: MediaQuery.of(context).size.height * .2,
                   
//                     decoration: BoxDecoration(
//                        color: Colors.white,
//                       borderRadius: BorderRadius.circular(MediaQuery.of(context).size.width * .02)
//                     ),
//                     padding:
//                         EdgeInsets.all(MediaQuery.of(context).size.width * .02),
//                     child: Column(
//                       children: [
//                         SizedBox(
//                           height: MediaQuery.of(context).size.height * .04,
//                         ),
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Flexible(
//                               child: Text(
//                                 "$message",
//                                 textAlign: TextAlign.center,
//                                 maxLines: 3,
//                                 style: headingStyle.copyWith(
//                                     fontSize: 12, color: Colors.black),
//                               ),
//                             )
//                           ],
//                         ),
//                         SizedBox(
//                           height: MediaQuery.of(context).size.height * .013,
//                         ),
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             GestureDetector(
//                               onTap: () {
//                                 AppRoutes.pop(context);
//                                 // AppRoutes.push(context, LoginScreen());
//                               },
//                               child: Container(
//                                   height:
//                                       MediaQuery.of(context).size.height * .06,
//                                   width:
//                                       MediaQuery.of(context).size.width * .25,
//                                   decoration: BoxDecoration(
//                                       borderRadius: BorderRadius.circular(
//                                           MediaQuery.of(context).size.width *
//                                               .02),
//                                       color: blue),
//                                   child: Center(
//                                     child: Text(
//                                       "ok",
//                                       textAlign: TextAlign.center,
//                                       style: headingStyle.copyWith(
//                                           fontSize: 16, color: Colors.white),
//                                     ),
//                                   )),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//                 Align(
//                   alignment: Alignment.topCenter,
//                   child: Container(
//                     width: MediaQuery.of(context).size.width * .2,
//                     height: MediaQuery.of(context).size.height * .1,
                    
//                     decoration:
//                         BoxDecoration(shape: BoxShape.circle, 
//                         image: DecorationImage(
//                           image: AssetImage("images/logo.png"),fit: BoxFit.fill
//                         ),
//                         color: blue),
                    
//                   ),
//                 ),
//               ],
//             ));
//   }
  
// }