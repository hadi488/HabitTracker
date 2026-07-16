import 'package:fl_sdp/fl_sdp.dart';
import 'package:flutter/material.dart';

Widget statCard({
  required BuildContext context,
  required String title,
  required Widget valueWidget,
  required IconData icon,
  Color? iconColor = const Color(0xffbfa47d),
  String? subtitle,
}) {
  final theme = Theme.of(context!);
  return Container(
    width: SDP.sdp(100),
    height: SDP.sdp(110),
    margin: SDP.margin(right: 12, bottom: 7),
    padding: SDP.padding(all: 10),
    decoration: BoxDecoration(
      color: theme.colorScheme.onPrimaryContainer,
      borderRadius: BorderRadius.circular(SDP.sdp(15)),
      boxShadow: [
        BoxShadow(
          color: theme.colorScheme.onSurface.withOpacity(0.05),
          offset: const Offset(2, 2),
          blurRadius: 8,
          spreadRadius: 2,
        ),
        BoxShadow(
          color: theme.colorScheme.onPrimary.withOpacity(0.08),
          offset: const Offset(-4, -4),
          blurRadius: 8,
        ),
      ],
    ),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: iconColor, size: SDP.sdp(16)),
            SizedBox(width: SDP.sdp(6)),
            Text(
              title,
              style: TextStyle(
                color: theme.colorScheme.onSurface,
                fontWeight: FontWeight.bold,
                fontSize: SDP.fontSdp(10),
              ),
            ),
          ],
        ),
        SizedBox(height: SDP.sdp(16)),
        valueWidget,
        // SizedBox(height: SDP.sdp(2)),
        Spacer(),
        Text(
          subtitle != null
              ? subtitle == "Progress"
                    ? "Progress"
                    : "$subtitle"
              : "No data",
          style: TextStyle(
            color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
            fontSize: SDP.fontSdp(9),
          ),
        ),
      ],
    ),
  );
}

Widget progressValueBar(double progress) {
  return Text(
    "${(progress * 100).toStringAsFixed(0)}%",
    style: TextStyle(
      color: Colors.white,
      fontSize: SDP.fontSdp(18),
      fontWeight: FontWeight.bold,
    ),
  );
}
