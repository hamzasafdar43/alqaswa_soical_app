import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../theme.dart';
import '../widgets/common.dart';

class PostDetailScreen extends StatefulWidget {
  const PostDetailScreen({super.key, required this.post});

  final Post post;

  @override
  State<PostDetailScreen> createState() => _PostDetailScreenState();
}

class _PostDetailScreenState extends State<PostDetailScreen> {
  final _reply = TextEditingController();
  late final List<Comment> _comments = [...widget.post.comments];

  @override
  void dispose() {
    _reply.dispose();
    super.dispose();
  }

  void _send() {
    final text = _reply.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _comments.add(Comment(me, 'now', text));
      _reply.clear();
    });
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    final post = widget.post;
    final count = post.commentCount + (_comments.length - post.comments.length);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Post'),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
              children: [
                Row(
                  children: [
                    Avatar(post.author),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(post.author.name,
                            style: const TextStyle(
                                fontWeight: FontWeight.w600, fontSize: 15)),
                        Text('${post.time} · ${post.topic}',
                            style: const TextStyle(
                                fontSize: 12, color: AppColors.inkMute)),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                AyahCard(post, large: true),
                const SizedBox(height: 14),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    color: AppColors.paperRaised,
                    border: Border.all(color: AppColors.line),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('SOURCE', style: AppText.sectionLabel),
                            const SizedBox(height: 2),
                            Text(post.source.label,
                                style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600)),
                          ],
                        ),
                      ),
                      if (post.source.checked)
                        const CheckedBadge(label: 'Checked'),
                    ],
                  ),
                ),
                if (post.caption.isNotEmpty) ...[
                  const SizedBox(height: 14),
                  Text(post.caption,
                      style: const TextStyle(
                          fontSize: 14, height: 1.5, color: AppColors.inkSoft)),
                ],
                const SizedBox(height: 18),
                const Divider(height: 1),
                const SizedBox(height: 14),
                Text('$count comments',
                    style: const TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w600)),
                const SizedBox(height: 12),
                for (final c in _comments) _CommentTile(c),
              ],
            ),
          ),
          Container(
            decoration: const BoxDecoration(
              color: AppColors.paperRaised,
              border: Border(top: BorderSide(color: AppColors.line)),
            ),
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
            child: SafeArea(
              top: false,
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _reply,
                      onSubmitted: (_) => _send(),
                      textInputAction: TextInputAction.send,
                      decoration: InputDecoration(
                        hintText: 'Write a kind comment…',
                        fillColor: AppColors.paper,
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(999)),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(999),
                          borderSide:
                              const BorderSide(color: AppColors.lineStrong),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  IconButton.filled(
                    tooltip: 'Send comment',
                    onPressed: _send,
                    style: IconButton.styleFrom(
                      backgroundColor: AppColors.brandDeep,
                      foregroundColor: AppColors.paperRaised,
                      minimumSize: const Size(44, 44),
                    ),
                    icon: const Icon(Icons.arrow_forward, size: 20),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CommentTile extends StatelessWidget {
  const _CommentTile(this.comment);

  final Comment comment;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Avatar(comment.author, size: 34),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text.rich(TextSpan(children: [
                  TextSpan(
                      text: comment.author.name,
                      style: const TextStyle(fontWeight: FontWeight.w600)),
                  TextSpan(
                      text: ' · ${comment.time}',
                      style: const TextStyle(color: AppColors.inkMute)),
                ]), style: const TextStyle(fontSize: 13)),
                const SizedBox(height: 2),
                SizedBox(
                  width: double.infinity,
                  child: Text(
                    comment.text,
                    textDirection: comment.isUrdu
                        ? TextDirection.rtl
                        : TextDirection.ltr,
                    style: comment.isUrdu
                        ? AppText.urdu.copyWith(color: AppColors.ink)
                        : const TextStyle(fontSize: 14, height: 1.45),
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: const Size(44, 32),
                    foregroundColor: AppColors.inkMute,
                    textStyle: const TextStyle(
                        fontSize: 12, fontWeight: FontWeight.w600),
                  ),
                  child: const Text('Reply'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
