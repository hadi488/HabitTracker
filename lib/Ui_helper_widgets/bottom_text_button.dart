import 'package:fl_sdp/fl_sdp.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

Widget bottomTextButton(
  BuildContext context,
  String text,
  String button,
  VoidCallback onPress,
) {
  final theme = Theme.of(context);
  return Center(
    child: RichText(
      text: TextSpan(
        text: text,
        style: theme.textTheme.bodyMedium!.copyWith(
          color: theme.colorScheme.onSurface.withOpacity(0.6),
          fontSize: SDP.fontSdp(11),
        ),
        children: [
          TextSpan(
            text: button,
            style: theme.textTheme.bodyMedium!.copyWith(
              color: theme.colorScheme.secondary,
              fontSize: SDP.fontSdp(12),
              fontWeight: FontWeight.w500,
            ),
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                onPress();
              },
          ),
        ],
      ),
    ),
  );
}
