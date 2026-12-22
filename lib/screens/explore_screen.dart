import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../widgets/post_card.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final _search = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  List<Post> get _results {
    final q = _query.toLowerCase();
    return posts.where((p) {
      final hay = [
        p.topic,
        p.caption,
        p.translation ?? '',
        p.source.label,
        p.author.name,
      ].join(' ').toLowerCase();
      return hay.contains(q);
    }).toList();
  }

  void _searchFor(String text) {
    _search.text = text;
    setState(() => _query = text);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        children: [
          const Text('Explore',
              style: TextStyle(
                  fontFamily: AppText.serif,
                  fontSize: 26,
                  fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          TextField(
            controller: _search,
            onChanged: (v) => setState(() => _query = v.trim()),
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: 'Search duas, ayahs, stories…',
              prefixIcon: const Icon(Icons.search, color: AppColors.inkMute),
              suffixIcon: _query.isEmpty
                  ? null
                  : IconButton(
                      tooltip: 'Clear search',
                      icon: const Icon(Icons.close),
                      onPressed: () => _searchFor(''),
                    ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: AppColors.lineStrong),
              ),
            ),
          ),
          const SizedBox(height: 22),
          if (_query.isNotEmpty) ..._buildResults() else ..._buildBrowse(),
        ],
      ),
    );
  }

  List<Widget> _buildResults() {
    final results = _results;
    return [
      SectionLabel('${results.length} results'),
      if (results.isEmpty)
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 24),
          child: Text('Nothing found. Try "dua", "Quran" or "manners".',
              style: TextStyle(color: AppColors.inkMute)),
        ),
      for (final p in results) ...[
        PostCard(p),
        const SizedBox(height: 14),
      ],
    ];
  }

  List<Widget> _buildBrowse() {
    return [
      const SectionLabel('Topics'),
      GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 170 / 76,
        children: [
          for (final t in exploreTopics)
            Material(
              color: t.background,
              borderRadius: BorderRadius.circular(16),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () => _searchFor(t.label),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(t.arabic,
                          textAlign: TextAlign.right,
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                              fontFamily: AppText.serif,
                              fontSize: 20,
                              height: 1,
                              color: t.ink)),
                      Text(t.label,
                          style: const TextStyle(
                              fontWeight: FontWeight.w600, fontSize: 15)),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
      const SizedBox(height: 22),
      const SectionLabel('Trending'),
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final tag in trendingTags)
            ActionChip(
              label: Text(tag),
              onPressed: () {},
              backgroundColor: AppColors.paperRaised,
              side: const BorderSide(color: AppColors.line),
              shape: const StadiumBorder(),
              labelStyle:
                  const TextStyle(fontSize: 13, color: AppColors.inkSoft),
            ),
        ],
      ),
      const SizedBox(height: 22),
      const SectionLabel('More from Al-Qaswa'),
      GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 170 / 64,
        children: [
          for (final app in qaswaApps)
            Material(
              color: AppColors.paperRaised,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: const BorderSide(color: AppColors.line),
              ),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Opens ${app.name}: ${app.url}')),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: app.color,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(app.letter,
                            style: const TextStyle(
                                fontFamily: AppText.serif,
                                fontSize: 18,
                                color: AppColors.paperRaised)),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(app.name,
                                style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14)),
                            Text(app.description,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                    fontSize: 12, color: AppColors.inkMute)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    ];
  }
}
