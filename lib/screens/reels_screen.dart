import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'post_detail_screen.dart';

/// Vertical, full-screen reels. Videos are drawn placeholders until real
/// clips (and a video player package) are added.
class ReelsScreen extends StatelessWidget {
  const ReelsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final reels = posts.where((p) => p.isReel).toList();
    return Stack(
      children: [
        PageView.builder(
          scrollDirection: Axis.vertical,
          itemCount: reels.length,
          itemBuilder: (_, i) => _ReelPage(reels[i]),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _FeedTab('For you', selected: true, onTap: () {}),
                const SizedBox(width: 22),
                _FeedTab('Following', selected: false, onTap: () {}),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _FeedTab extends StatelessWidget {
  const _FeedTab(this.label, {required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: selected ? AppColors.paperRaised : Colors.transparent,
              width: 2,
            ),
          ),
        ),
        child: Text(label,
            style: TextStyle(
              fontSize: 15,
              fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
              color: selected ? AppColors.paperRaised : const Color(0xFFC9BFA9),
            )),
      ),
    );
  }
}

class _ReelPage extends StatefulWidget {
  const _ReelPage(this.post);

  final Post post;

  @override
  State<_ReelPage> createState() => _ReelPageState();
}

class _ReelPageState extends State<_ReelPage> {
  bool _liked = false;
  bool _saved = false;
  bool _following = false;

  @override
  Widget build(BuildContext context) {
    final post = widget.post;
    return Stack(
      children: [
        const NightScene(large: true),
        Positioned(
          right: 6,
          bottom: 150,
          child: Column(
            children: [
              _SideAction(
                icon: _liked ? Icons.favorite : Icons.favorite_border,
                color: _liked ? const Color(0xFFE0604A) : AppColors.paperRaised,
                label: compactCount(post.likes + (_liked ? 1 : 0)),
                onTap: () => setState(() => _liked = !_liked),
              ),
              _SideAction(
                icon: Icons.chat_bubble_outline,
                label: '${post.commentCount}',
                onTap: () => Navigator.of(context).push(MaterialPageRoute(
                    builder: (_) => PostDetailScreen(post: post))),
              ),
              _SideAction(
                icon: _saved ? Icons.bookmark : Icons.bookmark_border,
                label: 'Save',
                onTap: () => setState(() => _saved = !_saved),
              ),
              _SideAction(
                icon: Icons.ios_share,
                label: 'Share',
                onTap: () {},
              ),
            ],
          ),
        ),
        Positioned(
          left: 16,
          right: 78,
          bottom: 20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (post.urdu != null)
                Container(
                  width: double.infinity,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.night.withValues(alpha: 0.72),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    post.urdu!,
                    textAlign: TextAlign.center,
                    textDirection: TextDirection.rtl,
                    style: AppText.urdu.copyWith(
                        color: AppColors.paperRaised, fontSize: 17),
                  ),
                ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border:
                          Border.all(color: AppColors.paperRaised, width: 2),
                    ),
                    child: Avatar(post.author, size: 34),
                  ),
                  const SizedBox(width: 10),
                  Flexible(
                    child: Text(post.author.name,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            color: AppColors.paperRaised,
                            fontWeight: FontWeight.w600,
                            fontSize: 15)),
                  ),
                  const SizedBox(width: 10),
                  OutlinedButton(
                    onPressed: () => setState(() => _following = !_following),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.paperRaised,
                      side: const BorderSide(color: AppColors.paperRaised),
                      minimumSize: const Size(0, 32),
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      textStyle: const TextStyle(
                          fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                    child: Text(_following ? 'Following' : 'Follow'),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.paperRaised,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (post.arabic != null)
                      Align(
                        alignment: Alignment.centerRight,
                        child: Text(post.arabic!,
                            textDirection: TextDirection.rtl,
                            style: AppText.arabic.copyWith(fontSize: 20)),
                      ),
                    if (post.translation != null)
                      Text(post.translation!,
                          style: const TextStyle(
                              fontSize: 12, color: AppColors.inkSoft)),
                    const SizedBox(height: 6),
                    Text('SOURCE · ${post.source.reference}',
                        style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: AppColors.brandDeep)),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              const Text('AI characters · Script checked by a scholar',
                  style: TextStyle(fontSize: 11, color: Color(0xFFC9BFA9))),
            ],
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: LinearProgressIndicator(
            value: 0.38,
            minHeight: 3,
            backgroundColor: AppColors.paperRaised.withValues(alpha: 0.25),
            color: AppColors.paperRaised,
          ),
        ),
      ],
    );
  }
}

class _SideAction extends StatelessWidget {
  const _SideAction({
    required this.icon,
    required this.label,
    required this.onTap,
    this.color = AppColors.paperRaised,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        child: Column(
          children: [
            Icon(icon, color: color, size: 30),
            const SizedBox(height: 4),
            Text(label,
                style: const TextStyle(
                    color: AppColors.paperRaised,
                    fontSize: 12,
                    fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}
