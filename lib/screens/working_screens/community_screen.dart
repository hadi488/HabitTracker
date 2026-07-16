import 'package:fl_sdp/fl_sdp.dart';
import 'package:flutter/material.dart';

class CommunityScreen extends StatelessWidget {
  CommunityScreen({super.key});
  // final CommunityController controller = Get.put(CommunityController());
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const primary = Color(0xffbfa47d);
    var isdark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Stack(
        children: [
          SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.only(bottom: SDP.sdp(120)),
              child: Column(
                children: [
                  /// TOP BAR
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: SDP.sdp(12),
                      vertical: SDP.sdp(10),
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: SDP.sdp(20),
                          backgroundImage: const NetworkImage(
                            "https://images.unsplash.com/photo-1494790108377-be9c29b29330",
                          ),
                        ),
                        Expanded(
                          child: Center(
                            child: Text(
                              "Community",
                              style: theme.textTheme.headlineMedium?.copyWith(
                                fontSize: SDP.fontSdp(16),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.all(SDP.sdp(10)),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: theme.colorScheme.surface,
                          ),
                          child: Icon(
                            Icons.notifications,
                            color: primary,
                            size: SDP.sdp(22),
                          ),
                        ),
                      ],
                    ),
                  ),

                  /// SEGMENTED CONTROL
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: SDP.sdp(12)),
                    child: Container(
                      padding: EdgeInsets.all(SDP.sdp(6)),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surface,
                        borderRadius: BorderRadius.circular(SDP.sdp(14)),
                      ),
                      child: Row(
                        children: [
                          Expanded(child: _segment(context, "Friends", true)),
                          Expanded(child: _segment(context, "Global", false)),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: SDP.sdp(20)),

                  /// ACTIVE CHALLENGES HEADER
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: SDP.sdp(12)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Active Challenges",
                          style: theme.textTheme.headlineMedium?.copyWith(
                            fontSize: SDP.fontSdp(14),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "See All",
                          style: TextStyle(
                            color: theme.colorScheme.secondary,
                            fontSize: SDP.fontSdp(12),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: SDP.sdp(14)),

                  /// CAROUSEL
                  SizedBox(
                    height: SDP.sdp(170),
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: EdgeInsets.symmetric(horizontal: SDP.sdp(12)),
                      children: [
                        _challengeCard(
                          context,
                          theme.colorScheme.primary,
                          "Health",
                          "30 Days of Yoga",
                          "842 Participants",
                          "Join Challenge",
                          true,
                        ),
                        SizedBox(width: SDP.sdp(16)),
                        _challengeCard(
                          context,
                          theme.colorScheme.primary,
                          "Mindfulness",
                          "Meditation Master",
                          "1.2k Participants",
                          "View Details",
                          false,
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: SDP.sdp(20)),

                  /// LEADERBOARD HEADER
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: SDP.sdp(20)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Leaderboard",
                          style: theme.textTheme.headlineMedium?.copyWith(
                            fontSize: SDP.fontSdp(14),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Row(
                          children: [
                            Icon(
                              Icons.info,
                              color: theme.colorScheme.secondary,
                              size: SDP.sdp(16),
                            ),
                            SizedBox(width: SDP.sdp(4)),
                            Text(
                              "Resets in 2d",
                              style: TextStyle(
                                color: theme.colorScheme.onSurface.withOpacity(
                                  .7,
                                ),
                                fontSize: SDP.fontSdp(11),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: SDP.sdp(14)),

                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: SDP.sdp(12)),
                    child: Column(
                      children: [
                        _leaderTile(
                          context,
                          "1",
                          "Sarah Jenkins",
                          "12,450 XP",
                          "45",
                          theme.colorScheme.secondary,
                          true,
                        ),
                        _leaderTile(
                          context,
                          "2",
                          "Mike Ross",
                          "11,200 XP",
                          "32",
                          theme.colorScheme.onSurface.withOpacity(.6),
                          false,
                        ),
                        _leaderTile(
                          context,
                          "3",
                          "Jessica Pearson",
                          "10,850 XP",
                          "28",
                          theme.colorScheme.onSurface.withOpacity(.6),
                          false,
                        ),
                        _leaderTile(
                          context,
                          "4",
                          "Harvey Specter",
                          "9,200 XP",
                          "12",
                          theme.colorScheme.onSurface.withOpacity(.6),
                          false,
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: SDP.sdp(100)),
                ],
              ),
            ),
          ),

          /// FAB
          Positioned(
            bottom: SDP.sdp(100),
            right: SDP.sdp(20),
            child: FloatingActionButton(
              backgroundColor: theme.colorScheme.primary,
              onPressed: () {},
              child: Icon(
                Icons.ios_share,
                color: theme.colorScheme.onSurface,
                size: SDP.sdp(26),
              ),
            ),
          ),

          /// BOTTOM BAR
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.all(SDP.sdp(16)),
              decoration: BoxDecoration(
                color: isdark
                    ? theme.colorScheme.onPrimaryContainer
                    : Colors.white,
                border: const Border(top: BorderSide(color: Colors.black54)),
              ),
              child: Row(
                children: [
                  Column(
                    children: [
                      Text(
                        "Rank",
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(
                            context,
                          ).colorScheme.onSurface.withOpacity(.7),
                          fontSize: SDP.fontSdp(12),
                        ),
                      ),
                      Text(
                        "14",
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(
                              fontSize: SDP.fontSdp(14),
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).colorScheme.secondary,
                            ),
                      ),
                    ],
                  ),
                  SizedBox(width: SDP.sdp(16)),
                  CircleAvatar(radius: SDP.sdp(20)),
                  SizedBox(width: SDP.sdp(12)),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "You",
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(
                              fontSize: SDP.fontSdp(14),
                              fontWeight: FontWeight.bold,
                              color: Theme.of(
                                context,
                              ).colorScheme.onSurface.withOpacity(.7),
                            ),
                      ),
                      Text(
                        "5,400 XP",
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.secondary,
                          fontSize: SDP.fontSdp(12),
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      Icon(
                        Icons.local_fire_department,
                        color: Colors.orange,
                        size: SDP.sdp(20),
                      ),
                      SizedBox(width: SDP.sdp(4)),
                      Text(
                        "14",
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(
                              fontSize: SDP.fontSdp(12),
                              fontWeight: FontWeight.bold,
                              color: Theme.of(
                                context,
                              ).colorScheme.onSurface.withOpacity(.6),
                            ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _segment(BuildContext context, String text, bool active) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: SDP.sdp(10)),
      decoration: BoxDecoration(
        color: active ? const Color(0xffbfa47d) : Colors.transparent,
        borderRadius: BorderRadius.circular(SDP.sdp(10)),
      ),
      child: Center(
        child: Text(
          text,
          style: TextStyle(
            color: active ? Colors.black : Colors.grey,
            fontSize: SDP.fontSdp(13),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _challengeCard(
    BuildContext context,
    Color color,
    String tag,
    String title,
    String participants,
    String button,
    bool filled,
  ) {
    final theme = Theme.of(context);
    return Container(
      width: SDP.sdp(280),
      padding: EdgeInsets.all(SDP.sdp(14)),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(SDP.sdp(16)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: SDP.sdp(8),
              vertical: SDP.sdp(3),
            ),
            decoration: BoxDecoration(
              color: color.withOpacity(.2),
              borderRadius: BorderRadius.circular(SDP.sdp(6)),
            ),
            child: Text(
              tag,
              style: TextStyle(
                color: theme.colorScheme.secondary,
                fontSize: SDP.fontSdp(10),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: SDP.sdp(6)),
          Text(
            title,
            style: theme.textTheme.headlineMedium?.copyWith(
              fontSize: SDP.fontSdp(14),
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: SDP.sdp(4)),
          Text(
            participants,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface.withOpacity(.7),
              fontSize: SDP.fontSdp(11),
            ),
          ),
          const Spacer(),
          Container(
            height: SDP.sdp(36),
            decoration: BoxDecoration(
              color: filled ? color : color,
              borderRadius: BorderRadius.circular(SDP.sdp(8)),
            ),
            child: Center(
              child: Text(
                button,
                style: TextStyle(
                  color: filled ? Colors.black : Colors.black,
                  fontSize: SDP.fontSdp(13),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _leaderTile(
    BuildContext context,
    String rank,
    String name,
    String xp,
    String streak,
    Color color,
    bool top,
  ) {
    final theme = Theme.of(context);
    return Container(
      margin: EdgeInsets.only(bottom: SDP.sdp(12)),
      padding: EdgeInsets.all(SDP.sdp(12)),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(SDP.sdp(16)),
        border: Border.all(
          color: top
              ? color.withOpacity(1)
              : Colors.grey.shade600.withOpacity(.5),
        ),
      ),
      child: Row(
        children: [
          Text(
            rank,
            style: theme.textTheme.headlineMedium?.copyWith(
              fontSize: SDP.fontSdp(15),
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          SizedBox(width: SDP.sdp(12)),
          CircleAvatar(radius: SDP.sdp(18)),
          SizedBox(width: SDP.sdp(12)),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontSize: SDP.fontSdp(14),
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.onSurface.withOpacity(.7),
                ),
              ),
              Text(
                xp,
                style: TextStyle(color: color, fontSize: SDP.fontSdp(12)),
              ),
            ],
          ),
          const Spacer(),
          Row(
            children: [
              Icon(
                Icons.local_fire_department,
                color: Colors.orange,
                size: SDP.sdp(18),
              ),
              SizedBox(width: SDP.sdp(4)),
              Text(
                streak,
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontSize: SDP.fontSdp(12),
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.onSurface.withOpacity(.6),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
