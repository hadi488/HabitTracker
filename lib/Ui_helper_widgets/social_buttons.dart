import 'package:fl_sdp/fl_sdp.dart';
import 'package:flutter/material.dart';

Widget socialButton(BuildContext context, IconData icon, VoidCallback? ontap) {
  final theme = Theme.of(context);
  return InkWell(
    onTap: ontap,
    child: Container(
      width: SDP.width * 0.15,
      height: SDP.height * 0.066,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(50),
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.onPrimary.withOpacity(0.3),
            offset: const Offset(4, 4),
            blurRadius: 8,
          ),
          BoxShadow(
            color: theme.colorScheme.onSurface.withOpacity(0.05),
            offset: const Offset(-4, -4),
            blurRadius: 8,
          ),
        ],
      ),
      child: Icon(icon, color: theme.iconTheme.color, size: SDP.sdp(22)),
    ),
  );
}
