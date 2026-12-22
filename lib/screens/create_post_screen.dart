import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../theme.dart';
import '../widgets/common.dart';

enum PostKind { text, photo, reel }

/// New post. A source (Quran ayah or hadith) is required, and every post is
/// sent for review before it goes public.
class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  final _formKey = GlobalKey<FormState>();
  final _body = TextEditingController();
  final _ref1 = TextEditingController();
  final _ref2 = TextEditingController();

  PostKind _kind = PostKind.text;
  SourceType _source = SourceType.quran;
  String _topic = 'Quran';
  String _language = 'Urdu';

  static const _topics = ['Duas', 'Quran', 'Manners', 'Stories', 'Salah', 'Family'];
  static const _languages = ['Urdu', 'English', 'Arabic'];

  @override
  void dispose() {
    _body.dispose();
    _ref1.dispose();
    _ref2.dispose();
    super.dispose();
  }

  void _send() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
          content: Text('Sent for review. We will tell you when it is public.')),
    );
  }

  String? _required(String? v) =>
      (v == null || v.trim().isEmpty) ? 'Required' : null;

  @override
  Widget build(BuildContext context) {
    final isQuran = _source == SourceType.quran;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Close',
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('New post'),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: FilledButton(
              onPressed: _send,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.brandDeep,
                foregroundColor: AppColors.paperRaised,
              ),
              child: const Text('Send'),
            ),
          ),
        ],
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1),
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
          children: [
            SegmentedButton<PostKind>(
              segments: const [
                ButtonSegment(
                    value: PostKind.text,
                    label: Text('Text'),
                    icon: Icon(Icons.notes)),
                ButtonSegment(
                    value: PostKind.photo,
                    label: Text('Photo'),
                    icon: Icon(Icons.image_outlined)),
                ButtonSegment(
                    value: PostKind.reel,
                    label: Text('Reel'),
                    icon: Icon(Icons.smart_display_outlined)),
              ],
              selected: {_kind},
              showSelectedIcon: false,
              onSelectionChanged: (s) => setState(() => _kind = s.first),
            ),
            const SizedBox(height: 18),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Avatar(me),
                const SizedBox(width: 10),
                Expanded(
                  child: TextFormField(
                    controller: _body,
                    minLines: 3,
                    maxLines: 6,
                    validator: _required,
                    decoration: const InputDecoration(
                      hintText: 'Share a reminder, a dua or a lesson…',
                      filled: false,
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                    ),
                  ),
                ),
              ],
            ),
            if (_kind != PostKind.text) ...[
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: () {},
                icon: Icon(_kind == PostKind.photo
                    ? Icons.add_photo_alternate_outlined
                    : Icons.video_call_outlined),
                label: Text(
                    _kind == PostKind.photo ? 'Add a photo' : 'Add a video'),
              ),
            ],
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.paperRaised,
                border: Border.all(color: AppColors.line),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Text('Source',
                          style: TextStyle(
                              fontSize: 15, fontWeight: FontWeight.w600)),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF5E6E0),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: const Text('Required',
                            style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF9A4A36))),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    children: [
                      PillChip(
                        label: 'Quran',
                        selected: isQuran,
                        onTap: () =>
                            setState(() => _source = SourceType.quran),
                      ),
                      PillChip(
                        label: 'Hadith',
                        selected: !isQuran,
                        onTap: () =>
                            setState(() => _source = SourceType.hadith),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _ref1,
                          validator: _required,
                          decoration: InputDecoration(
                            labelText: isQuran ? 'Surah' : 'Book',
                            hintText:
                                isQuran ? 'Ash-Sharh (94)' : 'Sahih al-Bukhari',
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextFormField(
                          controller: _ref2,
                          validator: _required,
                          keyboardType: TextInputType.text,
                          decoration: InputDecoration(
                            labelText: isQuran ? 'Ayah' : 'Number',
                            hintText: isQuran ? '5–6' : '6324',
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            const Text('Topic',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final t in _topics)
                  PillChip(
                    label: t,
                    selected: t == _topic,
                    onTap: () => setState(() => _topic = t),
                  ),
              ],
            ),
            const SizedBox(height: 18),
            const Text('Language',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              children: [
                for (final l in _languages)
                  PillChip(
                    label: l,
                    selected: l == _language,
                    onTap: () => setState(() => _language = l),
                  ),
              ],
            ),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: AppColors.tealTint,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.verified_user_outlined,
                      size: 20, color: Color(0xFF1F4A43)),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'A reviewer checks the source before your post goes public. '
                      'This usually takes less than a day.',
                      style: TextStyle(
                          fontSize: 13, height: 1.45, color: Color(0xFF1F4A43)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
