import 'package:fl_sdp/fl_sdp.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/analytics_viewModel.dart';

class AnalyticsScreen extends StatelessWidget {
  AnalyticsScreen({super.key});
  final controlller = Get.find<AnalyticsViewmodel>();
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,

        title: Padding(
          padding: SDP.padding(top: 12, bottom: 8),
          child: Text(
            "Analytics & Progress",
            style: theme.textTheme.titleMedium?.copyWith(
              fontSize: SDP.fontSdp(14),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        centerTitle: true,
      ),
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            SDP.sdp(16),
            SDP.sdp(10),
            SDP.sdp(16),
            SDP.sdp(120),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// HEADER
              SizedBox(height: SDP.sdp(10)),

              /// SEGMENTED FILTER
              Container(
                padding: EdgeInsets.all(SDP.sdp(3)),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(SDP.sdp(20)),
                ),
                child: Row(
                  children: [
                    Obx(
                      () => Expanded(
                        child: _segment(
                          context,
                          "Week",
                          controlller.weekSelected.value,
                          () {
                            controlller.onItemTapped(0);
                          },
                        ),
                      ),
                    ),
                    Obx(
                      () => Expanded(
                        child: _segment(
                          context,
                          "Month",
                          controlller.monthSelected.value,
                          () {
                            controlller.onItemTapped(1);
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: SDP.sdp(24)),

              /// HABIT COMPLETION CARD
              _completionCard(
                context,
                controlller,
                theme.colorScheme.primary,
                theme.colorScheme.surface,
              ),

              SizedBox(height: SDP.sdp(24)),

              Obx(
                () => controlller.selectedIndex.value == 0
                    ? _weeklyChart(context, theme.colorScheme.primary)
                    : _monthlyChart(context, theme.colorScheme.primary),
              ),

              SizedBox(height: SDP.sdp(10)),
            ],
          ),
        ),
      ),
    );
  }

  /// SEGMENT BUTTON
  Widget _segment(
    BuildContext context,
    String text,
    bool active,
    VoidCallback onPressed,
  ) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: () {
        onPressed();
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: SDP.sdp(6)),
        decoration: BoxDecoration(
          color: active ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(SDP.sdp(20)),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontSize: SDP.fontSdp(12),
              fontWeight: FontWeight.w600,
              color: active ? Colors.black87 : Colors.grey,
            ),
          ),
        ),
      ),
    );
  }

  /// COMPLETION CARD
  Widget _completionCard(
    BuildContext context,
    AnalyticsViewmodel controller,
    Color primary,
    Color surfaceDark,
  ) {
    var stop1 = controller.completionRate.value / 100;
    var stop2 = controller.completionRate.value / 100;
    final theme = Theme.of(context);
    return Container(
      padding: EdgeInsets.all(SDP.sdp(16)),
      decoration: BoxDecoration(
        color: surfaceDark,
        borderRadius: BorderRadius.circular(SDP.sdp(16)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Habit Completion",
                style: theme.textTheme.titleMedium?.copyWith(
                  fontSize: SDP.fontSdp(14),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: SDP.sdp(20)),

          /// DONUT CHART
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: SDP.sdp(120),
                    height: SDP.sdp(120),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: SweepGradient(
                        transform: GradientRotation(-3.14 / 2),
                        colors: [
                          Color(0xffbfa47d),
                          theme.colorScheme.onPrimaryContainer,
                        ],
                        stops: [stop1, stop2],
                      ),
                    ),
                  ),
                  Container(
                    width: SDP.sdp(90),
                    height: SDP.sdp(90),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: theme.colorScheme.onPrimary,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          controller.completionRate.value.toString() + " %",
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontSize: SDP.fontSdp(18),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "SUCCESS",
                          style: TextStyle(
                            fontSize: SDP.fontSdp(9),
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(width: SDP.sdp(20)),
              Obx(
                () => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _legend(
                      context,
                      primary,
                      "Completed",
                      controller.completedHabits.value.toString() + " Habits",
                    ),

                    SizedBox(height: SDP.sdp(10)),
                    _legend(
                      context,
                      const Color(0xff3a3a3a),
                      "Missed",
                      controller.missedHabits.value.toString() + " Habits",
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _legend(
    BuildContext context,
    Color color,
    String title,
    String subtitle,
  ) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Container(
          width: SDP.sdp(10),
          height: SDP.sdp(10),
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        SizedBox(width: SDP.sdp(8)),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontSize: SDP.fontSdp(11),
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.onSurface,
              ),
            ),
            Text(
              subtitle,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontSize: SDP.fontSdp(9),
                color: theme.colorScheme.onSurface.withOpacity(0.7),
              ),
            ),
          ],
        ),
      ],
    );
  }

  /// WEEKLY CHART
  Widget _weeklyChart(BuildContext context, Color primary) {
    final theme = Theme.of(context);
    return Obx(
      () => Container(
        padding: EdgeInsets.all(SDP.sdp(16)),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(SDP.sdp(16)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              controlller.weekSelected.value
                  ? "Weekly Performance"
                  : "Monthly Performance",
              style: theme.textTheme.titleMedium?.copyWith(
                fontSize: SDP.fontSdp(14),
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: SDP.sdp(4)),
            Text(
              controlller.weekSelected.value
                  ? "Last 7 days progress overview"
                  : "Last 4 weeks progress overview",
              style: theme.textTheme.bodyMedium?.copyWith(
                fontSize: SDP.fontSdp(12),
                color: theme.colorScheme.onSurface.withOpacity(0.7),
              ),
            ),
            SizedBox(height: SDP.sdp(18)),
            SizedBox(
              height: SDP.sdp(160),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(controlller.weeklyProgress.length, (i) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        width: SDP.sdp(14),
                        height: SDP.sdp(
                          130 *
                              (controlller.weeklyProgress.values.elementAt(i) /
                                  100),
                        ),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0xffbfa47d), Color(0xffa28860)],
                          ),
                          borderRadius: BorderRadius.circular(SDP.sdp(4)),
                        ),
                      ),
                      SizedBox(height: SDP.sdp(6)),
                      Text(
                        controlller.weeklyProgress.keys.elementAt(i),
                        style: TextStyle(
                          fontSize: SDP.fontSdp(10),
                          color: i == controlller.weeklyProgress.length - 1
                              ? theme.colorScheme.secondary
                              : Colors.grey,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _monthlyChart(BuildContext contextl, Color primary) {
    final theme = Theme.of(contextl);
    return Obx(
      () => Container(
        padding: EdgeInsets.all(SDP.sdp(16)),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(SDP.sdp(16)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              controlller.weekSelected.value
                  ? "Weekly Performance"
                  : "Monthly Performance",
              style: theme.textTheme.titleMedium?.copyWith(
                fontSize: SDP.fontSdp(14),
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: SDP.sdp(4)),
            Text(
              controlller.weekSelected.value
                  ? "Last 7 days progress overview"
                  : "Last 4 weeks progress overview",
              style: theme.textTheme.bodyMedium?.copyWith(
                fontSize: SDP.fontSdp(12),
                color: theme.colorScheme.onSurface.withOpacity(0.7),
              ),
            ),
            SizedBox(height: SDP.sdp(18)),
            SingleChildScrollView(
              child: SizedBox(
                height: SDP.sdp(160),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(controlller.monthlyProgress.length, (
                    i,
                  ) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          width: SDP.sdp(14),
                          height: SDP.sdp(
                            130 *
                                (controlller.monthlyProgress.values.elementAt(
                                      i,
                                    ) /
                                    100),
                          ),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Color(0xffbfa47d), Color(0xffa28860)],
                            ),
                            borderRadius: BorderRadius.circular(SDP.sdp(4)),
                          ),
                        ),
                        SizedBox(height: SDP.sdp(6)),
                        Text(
                          controlller.monthlyProgress.keys.elementAt(i),
                          style: TextStyle(
                            fontSize: SDP.fontSdp(10),
                            color: i == controlller.monthlyProgress.length - 1
                                ? theme.colorScheme.secondary
                                : Colors.grey,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    );
                  }),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
