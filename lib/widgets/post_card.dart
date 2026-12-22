import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../screens/post_detail_screen.dart';
import '../theme.dart';
import 'common.dart';

class PostCard extends StatefulWidget {
  const PostCard(this.post, {super.key, this.onOpenReel});

  final Post post;
  final VoidCallback? onOpenReel;

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  bool _liked = false;
  bool _saved = false;

  void _openDetail() => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => PostDetailScreen(post: widget.post)),
      );

  @override
  Widget build(BuildContext context) {
    final post = widget.post;
    return Container(
      decoration: BoxDecoration(
        color: AppColors.paperRaised,
        border: Border.all(color: AppColors.line),
        borderRadius: BorderRadius.circular(18),
      ),
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Avatar(post.author),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(post.author.name,
                        style: const TextStyle(
                            fontWeight: FontWeight.w600, fontSize: 15)),
                    Text(
                      post.isReel
                          ? '${post.author.subtitle} · reel'
                          : '${post.time} · ${post.topic}',
                      style: const TextStyle(
                          fontSize: 12, color: AppColors.inkMute),
                    ),
                  ],
                ),
              ),
              if (post.source.checked) const CheckedBadge(),
            ],
          ),
          const SizedBox(height: 12),
          if (post.isReel)
            _ReelPreview(post: post, onTap: widget.onOpenReel)
          else
            InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: _openDetail,
              child: AyahCard(post),
            ),
          if (post.isReel) ...[
            const SizedBox(height: 10),
            SourceChip(post.source, filled: false),
          ],
          if (post.caption.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(2, 12, 2, 0),
              child: Text(post.caption,
                  style: const TextStyle(
                      fontSize: 14, height: 1.5, color: AppColors.inkSoft)),
            ),
          Row(
            children: [
              _Action(
                icon: _liked ? Icons.favorite : Icons.favorite_border,
                color: _liked ? AppColors.like : AppColors.inkSoft,
                label: compactCount(post.likes + (_liked ? 1 : 0)),
                tooltip: _liked ? 'Unlike' : 'Like',
                onTap: () => setState(() => _liked = !_liked),
              ),
              _Action(
                icon: Icons.chat_bubble_outline,
                label: '${post.commentCount}',
                tooltip: 'Comments',
                onTap: _openDetail,
              ),
              _Action(
                icon: Icons.ios_share,
                tooltip: 'Share',
                onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Sharing comes in a later version')),
                ),
              ),
              const Spacer(),
              _Action(
                icon: _saved ? Icons.bookmark : Icons.bookmark_border,
                tooltip: _saved ? 'Remove from saved' : 'Save',
                onTap: () => setState(() => _saved = !_saved),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ReelPreview extends StatelessWidget {
  const _ReelPreview({required this.post, this.onTap});

  final Post post;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Play reel',
      child: GestureDetector(
        onTap: onTap,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: SizedBox(
            height: 200,
            child: Stack(
              children: [
                const NightScene(),
                Center(
                  child: Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: AppColors.paperRaised.withValues(alpha: 0.92),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.play_arrow_rounded,
                        size: 32, color: AppColors.ink),
                  ),
                ),
                if (post.reelTitleUrdu != null)
                  Positioned(
                    left: 14,
                    right: 14,
                    bottom: 10,
                    child: Text(
                      post.reelTitleUrdu!,
                      textDirection: TextDirection.rtl,
                      style: const TextStyle(
                          color: AppColors.paperRaised, fontSize: 16),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Action extends StatelessWidget {
  const _Action({
    required this.icon,
    required this.tooltip,
    required this.onTap,
    this.label,
    this.color = AppColors.inkSoft,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;
  final String? label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 44, minWidth: 44),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: color, size: 22),
                if (label != null) ...[
                  const SizedBox(width: 6),
                  Text(label!,
                      style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: color)),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
