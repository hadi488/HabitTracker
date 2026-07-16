import 'package:fl_sdp/fl_sdp.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

Widget buildPasswordInput({
  required BuildContext context,
  required String label,
  required String hint,
  required RxBool isVisible,
  required VoidCallback onToggle,
  required TextEditingController? controller,
}) {
  final theme = Theme.of(context);
  return Padding(
    padding: SDP.padding(bottom: 15),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.bodyMedium!.copyWith(
            color: theme.colorScheme.onSurface,
            fontSize: SDP.fontSdp(12),
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: SDP.sdp(8)),

        Container(
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(50),
            boxShadow: [
              BoxShadow(
                color: theme.colorScheme.onPrimary,
                offset: const Offset(4, 4),
                blurRadius: 8,
                spreadRadius: 1,
              ),
              BoxShadow(
                color: theme.colorScheme.onSurface.withOpacity(0.05),
                offset: const Offset(-4, -4),
                blurRadius: 8,
                spreadRadius: 1,
              ),
            ],
          ),

          child: Obx(
            () => TextField(
              textAlignVertical: TextAlignVertical.center,
              controller: controller,
              obscureText: !isVisible.value,
              style: theme.textTheme.bodyMedium!.copyWith(
                color: theme.colorScheme.onSurface,
                fontSize: SDP.fontSdp(12),
              ),

              decoration: InputDecoration(
                hintText: hint,
                hintStyle: theme.textTheme.bodyMedium!.copyWith(
                  color: theme.colorScheme.onSurface.withOpacity(0.38),
                  fontSize: SDP.fontSdp(12),
                ),
                filled: true,
                fillColor: Colors.transparent,

                suffixIcon: IconButton(
                  icon: Icon(
                    isVisible.value ? Icons.visibility : Icons.visibility_off,
                    color: theme.iconTheme.color!.withOpacity(0.6),
                    size: SDP.sdp(18),
                  ),
                  onPressed: () {
                    onToggle();
                  },
                ),

                contentPadding: SDP.padding(horizontal: 18, vertical: 10),

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(50),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
