import 'package:fl_sdp/fl_sdp.dart';
import 'package:flutter/material.dart';

Widget longButton(
  String text,
  IconData icon,
  VoidCallback? onPressed, {
  bool isLoading = false,
}) {
  return SizedBox(
    width: SDP.width,
    height: 55,
    child: ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xffbfa47d),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
      ),
      onPressed: () {
        onPressed?.call();
      },
      child: isLoading
          ? SizedBox(
              height: SDP.sdp(22),
              width: SDP.sdp(22),
              child: CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 2,
              ),
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  text,
                  style: TextStyle(
                    fontSize: SDP.fontSdp(14),
                    color: Colors.white,
                  ),
                ),
                SizedBox(width: SDP.sdp(7)),
                Icon(icon, color: Colors.white, size: SDP.sdp(14)),
              ],
            ),
    ),
  );
}
