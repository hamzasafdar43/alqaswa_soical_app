import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../theme.dart';
import '../widgets/app_logo.dart';
import '../widgets/common.dart';
import '../widgets/post_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, this.onOpenReels});

  final VoidCallback? onOpenReels;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _topic = feedTopics.first;

  List<Post> get _visible => _topic == feedTopics.first
      ? posts
      : posts.where((p) => p.topic == _topic).toList();

  @override
  Widget build(BuildContext context) {
    final visible = _visible;
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 12, 6),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Expanded(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Row(
                      children: [
                        AppLogo(size: 34),
                        SizedBox(width: 10),
                        Text('Al-Qaswa',
                            style: TextStyle(
                                fontFamily: AppText.serif,
                                fontSize: 26,
                                fontWeight: FontWeight.w600)),
                        SizedBox(width: 10),
                        Text('القصواء',
                            textDirection: TextDirection.rtl,
                            style: TextStyle(
                                fontFamily: AppText.serif,
                                fontSize: 18,
                                color: AppColors.brandDeep)),
                      ],
                    ),
                  ),
                ),
                IconButton(
                  tooltip: 'Notifications',
                  onPressed: () {},
                  style: IconButton.styleFrom(
                    backgroundColor: AppColors.paperRaised,
                    side: const BorderSide(color: AppColors.line),
                  ),
                  icon: const Icon(Icons.notifications_none,
                      color: AppColors.inkSoft),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 56,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              itemCount: feedTopics.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (_, i) => PillChip(
                label: feedTopics[i],
                selected: feedTopics[i] == _topic,
                onTap: () => setState(() => _topic = feedTopics[i]),
              ),
            ),
          ),
          Expanded(
            child: visible.isEmpty
                ? const Center(
                    child: Padding(
                      padding: EdgeInsets.all(32),
                      child: Text('No posts in this topic yet.',
                          style: TextStyle(color: AppColors.inkMute)),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                    itemCount: visible.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 14),
                    itemBuilder: (_, i) =>
                        PostCard(visible[i], onOpenReel: widget.onOpenReels),
                  ),
          ),
        ],
      ),
    );
  }
}
