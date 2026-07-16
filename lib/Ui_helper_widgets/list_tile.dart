import 'package:fl_sdp/fl_sdp.dart';
import 'package:flutter/material.dart';

Widget habitTile({
  required BuildContext context,
  required String title,
  required IconData icon,
  required String category,
  required bool isDisabled,
  Color? iconColor = const Color(0xffbfa47d),
  required bool isCompleted,
  required VoidCallback onCheckBoxToggle,
}) {
  final theme = Theme.of(context);
  return Container(
    margin: SDP.margin(vertical: 6),
    padding: SDP.padding(all: 10),
    decoration: BoxDecoration(
      color: theme.colorScheme.onPrimaryContainer,
      borderRadius: BorderRadius.circular(SDP.sdp(20)),
      boxShadow: [
        BoxShadow(
          color: theme.colorScheme.onSurface.withOpacity(0.05),
          offset: const Offset(4, 4),
          blurRadius: 8,
        ),
        BoxShadow(
          color: theme.colorScheme.onPrimary.withOpacity(0.08),
          offset: const Offset(-2, -2),
          blurRadius: 8,
        ),
      ],
    ),
    child: Row(
      children: [
        Container(
          padding: SDP.padding(all: 8),
          decoration: BoxDecoration(
            color: theme.colorScheme.onPrimary.withOpacity(0.5),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: theme.colorScheme.onSurface.withOpacity(0.05),
                offset: const Offset(4, 4),
                blurRadius: 8,
              ),
              BoxShadow(
                color: theme.colorScheme.onPrimary.withOpacity(0.08),
                offset: const Offset(-2, -2),
                blurRadius: 8,
              ),
            ],
          ),
          child: Icon(icon, color: iconColor, size: SDP.sdp(18)),
        ),

        SizedBox(width: SDP.sdp(12)),

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                color: theme.colorScheme.onSurface,
                fontWeight: FontWeight.bold,
                fontSize: SDP.fontSdp(11),
              ),
            ),
            Row(
              children: [
                Container(
                  padding: SDP.padding(horizontal: 4, vertical: 2),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.onPrimary.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.black87, width: 0.3),
                    gradient: LinearGradient(
                      colors: [
                        theme.colorScheme.surface.withValues(alpha: 0.1),
                        theme.colorScheme.onSurface.withOpacity(0.2),
                      ],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                  ),
                  child: Text(
                    category,
                    style: TextStyle(
                      color: theme.colorScheme.primary,
                      fontSize: SDP.fontSdp(7),
                    ),
                  ),
                ),
                SizedBox(width: SDP.sdp(8)),
                Text(
                  isCompleted ? "Completed" : "In Progress",
                  style: TextStyle(
                    color: isCompleted
                        ? theme.colorScheme.primary
                        : theme.colorScheme.onSurface.withValues(alpha: 0.6),
                    fontSize: SDP.fontSdp(8),
                  ),
                ),
              ],
            ),
          ],
        ),

        Spacer(),

        Transform.scale(
          scale: 1.8,
          child: Checkbox(
            key: Key('habit_checkbox_$title'),
            side: BorderSide(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
              width: SDP.sdp(1.2),
            ),
            checkColor: Color(0xff1d1a16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(SDP.sdp(20)),
            ),
            value: isCompleted,
            activeColor: const Color(0xffbfa47d),
            onChanged: isDisabled
                ? null
                : (v) {
                    onCheckBoxToggle();
                  },
          ),
        ),
      ],
    ),
  );
}
