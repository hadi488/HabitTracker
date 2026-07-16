import 'package:fl_sdp/fl_sdp.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:habittracker/controllers/intro_controllers/intro_controller.dart';

class IntroScreen1 extends StatelessWidget {
  IntroScreen1({super.key});

  final IntroController introController = Get.find<IntroController>();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isdark = theme.brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SizedBox(
        height: SDP.height,
        width: SDP.width,
        child: SingleChildScrollView(
          child: Column(
            children: [
              // SKIP BUTTON
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                      top: SDP.sdp(30),
                      right: SDP.sdp(20),
                    ),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: theme.colorScheme.surface.withOpacity(
                          0.1,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(SDP.sdp(20)),
                        ),
                      ),
                      onPressed: () {
                        introController.skip();
                      },
                      child: Text(
                        "Skip",
                        style: theme.textTheme.bodyMedium!.copyWith(
                          color: theme.colorScheme.onSurface,
                          fontSize: SDP.fontSdp(12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: SDP.sdp(20)),

              // IMAGE CONTAINER
              Container(
                height: SDP.sdp(250),
                width: SDP.sdp(220),
                padding: SDP.padding(horizontal: 20),
                margin: SDP.margin(horizontal: 40),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(SDP.sdp(30)),
                  border: Border.all(
                    color: isdark ? Colors.black : Colors.white,
                    width: 0.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: isdark
                          ? Colors.black.withOpacity(0.8)
                          : Colors.white.withOpacity(0.3),
                      offset: const Offset(4, 4),
                      blurRadius: 8,
                      spreadRadius: 1,
                    ),
                    BoxShadow(
                      color: isdark
                          ? Colors.white.withOpacity(0.07)
                          : Colors.black.withOpacity(0.14),
                      offset: const Offset(-4, -4),
                      blurRadius: 8,
                      spreadRadius: 1,
                    ),
                  ],
                ),

                child: Image.asset(
                  "assets/images/intro_1.jpg",
                  fit: BoxFit.scaleDown,
                ),
              ),

              SizedBox(height: SDP.height * 0.05),

              // TITLE
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Track Habits",
                    style: theme.textTheme.headlineMedium!.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: SDP.fontSdp(20),
                    ),
                  ),

                  SizedBox(width: SDP.sdp(5)),

                  Text(
                    "Easily",
                    style: theme.textTheme.headlineMedium!.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: SDP.fontSdp(20),
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ],
              ),

              SizedBox(height: SDP.sdp(15)),

              // DESCRIPTION
              Padding(
                padding: EdgeInsets.symmetric(horizontal: SDP.sdp(30)),
                child: Text(
                  "Build better routines and monitor your daily progress with ease",
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium!.copyWith(
                    color: theme.colorScheme.onSurface.withOpacity(0.7),
                    fontSize: SDP.fontSdp(10),
                  ),
                ),
              ),

              SizedBox(height: SDP.sdp(50)),

              // INDICATORS - GETX PART
              Obx(
                () => Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(introController.totalPages!, (index) {
                    final currentIndex = introController.currentIndex.value;
                    bool isActive = currentIndex == index;

                    return Container(
                      margin: EdgeInsets.symmetric(horizontal: SDP.sdp(4)),
                      width: isActive ? SDP.sdp(20) : SDP.sdp(6),
                      height: SDP.sdp(6),
                      decoration: BoxDecoration(
                        color: isActive
                            ? Color(0xffbfa47d)
                            : theme.colorScheme.onSurface.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(5),
                        boxShadow: isActive
                            ? [
                                BoxShadow(
                                  color: Color(0xffbfa47d).withOpacity(0.6),
                                  blurRadius: 4,
                                ),
                              ]
                            : null,
                      ),
                    );
                  }),
                ),
              ),

              SizedBox(height: SDP.sdp(30)),

              // NEXT BUTTON
              Container(
                width: SDP.width,
                margin: const EdgeInsets.symmetric(horizontal: 25),
                child: ElevatedButton(
                  onPressed: () {
                    introController.next();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xffbfa47d),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(40),
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(SDP.sdp(10)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Next",
                          style: TextStyle(
                            fontSize: SDP.fontSdp(14),
                            color: const Color(0xff1d1a16),
                          ),
                        ),

                        SizedBox(width: SDP.sdp(10)),

                        const Icon(
                          Icons.arrow_forward,
                          color: Color(0xff1d1a16),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: SDP.sdp(20)),
            ],
          ),
        ),
      ),
    );
  }
}
