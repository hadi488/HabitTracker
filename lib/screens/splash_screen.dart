import 'package:fl_sdp/fl_sdp.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:habittracker/controllers/splash_controller/splash_controller.dart';

class SplashScreen extends StatelessWidget {
  SplashScreen({super.key});
  SplashController splashController = Get.put(SplashController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff1d1a16),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            height: SDP.sdp(210),
            width: SDP.sdp(210),
            decoration: BoxDecoration(
              // color: Colors.transparent,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Color(0xff1d1a16),
                  spreadRadius: 5,
                  blurRadius: 7,
                  offset: Offset(0, 3), // changes position of shadow
                ),
              ],
              gradient: RadialGradient(
                colors: [Color(0xff1d1a16), Color(0xffbfa47d)],
                center: Alignment.center,
                radius: -0.8,
              ),
            ),
            child: Container(
              margin: EdgeInsets.all(50),
              height: SDP.sdp(110),
              width: SDP.sdp(110),
              decoration: BoxDecoration(
                color: Color(0xff1d1a16),
                borderRadius: BorderRadius.circular(40),
                border: Border.all(color: Colors.black45, width: 0.5),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.5),
                    spreadRadius: 5,
                    blurRadius: 7,
                    offset: Offset(2, 2), // changes position of shadow
                  ),
                  BoxShadow(
                    color: Colors.white12.withOpacity(0.04),
                    spreadRadius: 5,
                    blurRadius: 7,
                    offset: Offset(-2, -2), // changes position of shadow
                  ),
                ],
              ),

              child: Container(
                width: SDP.sdp(80),
                height: SDP.sdp(80),
                margin: EdgeInsets.all(10),
                child: Image.asset(
                  "assets/images/splash.png",
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Habit",
                style: TextStyle(
                  fontSize: SDP.fontSdp(28),
                  fontWeight: FontWeight.bold,
                  color: Color(0xffbfa47d),
                ),
              ),
              // SizedBox(height: 20),
              Text(
                "Flow",
                style: TextStyle(
                  fontSize: SDP.fontSdp(28),
                  color: Color(0xffbfa47d),
                ),
              ),
            ],
          ),
          SizedBox(height: SDP.sdp(5)),
          Text(
            "BUILD BETTER DAYS",
            style: TextStyle(fontSize: SDP.fontSdp(11), color: Colors.white30),
          ),
        ],
      ),
    );
  }
}
