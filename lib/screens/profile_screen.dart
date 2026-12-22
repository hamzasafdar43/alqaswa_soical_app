import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../theme.dart';
import 'post_detail_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const _tabs = ['Posts', 'Reels', 'Saved'];
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        children: [
          Row(
            children: [
              const Text('@abdullah.k',
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
              const Spacer(),
              IconButton(
                tooltip: 'Settings',
                onPressed: () {},
                icon: const Icon(Icons.menu, color: AppColors.inkSoft),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Container(
                width: 80,
                height: 80,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.brandTint,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.paperRaised, width: 3),
                  boxShadow: const [
                    BoxShadow(color: AppColors.line, spreadRadius: 1)
                  ],
                ),
                child: Text(me.initials,
                    style: const TextStyle(
                        fontFamily: AppText.serif,
                        fontSize: 32,
                        fontWeight: FontWeight.w600,
                        color: AppColors.brandDeep)),
              ),
              const SizedBox(width: 18),
              const Expanded(
                child: Row(
                  children: [
                    _Stat('42', 'Posts'),
                    _Stat('310', 'Followers'),
                    _Stat('128', 'Following'),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(me.name,
              style: const TextStyle(
                  fontFamily: AppText.serif,
                  fontSize: 22,
                  fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          const Text('Learning one ayah at a time. Lahore · Urdu & English',
              style: TextStyle(
                  fontSize: 14, height: 1.5, color: AppColors.inkSoft)),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(child: _ProfileButton('Edit profile', onTap: () {})),
              const SizedBox(width: 8),
              Expanded(child: _ProfileButton('Share profile', onTap: () {})),
            ],
          ),
          const SizedBox(height: 16),
          Material(
            color: AppColors.teal,
            borderRadius: BorderRadius.circular(16),
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                    content: Text('Opens the Salah app: alqaswa.app/#salah')),
              ),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppColors.paperRaised.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text('ص',
                          style: TextStyle(
                              fontFamily: AppText.serif,
                              fontSize: 20,
                              color: AppColors.paperRaised)),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Today in Salah',
                              style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                  color: AppColors.paperRaised)),
                          Text('3 of 5 prayers marked · open the app',
                              style: TextStyle(
                                  fontSize: 12, color: Color(0xFFD6E7E3))),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right,
                        color: AppColors.paperRaised),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: AppColors.line)),
            ),
            child: Row(
              children: [
                for (var i = 0; i < _tabs.length; i++)
                  Expanded(
                    child: Semantics(
                      selected: i == _tab,
                      child: InkWell(
                        onTap: () => setState(() => _tab = i),
                        child: Container(
                          height: 44,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            border: Border(
                              bottom: BorderSide(
                                color: i == _tab
                                    ? AppColors.brandDeep
                                    : Colors.transparent,
                                width: 2,
                              ),
                            ),
                          ),
                          child: Text(_tabs[i],
                              style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                  color: i == _tab
                                      ? AppColors.ink
                                      : AppColors.inkMute)),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 4,
            crossAxisSpacing: 4,
            children: [
              for (final t in profileTiles)
                Material(
                  color: t.background,
                  borderRadius: BorderRadius.circular(8),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(8),
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => PostDetailScreen(post: posts.first))),
                    child: Padding(
                      padding: const EdgeInsets.all(6),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(t.arabic,
                              textDirection: TextDirection.rtl,
                              style: TextStyle(
                                  fontFamily: AppText.serif,
                                  fontSize: 22,
                                  height: 1.2,
                                  color: t.ink)),
                          const SizedBox(height: 4),
                          FittedBox(
                            child: Text(t.source,
                                style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 0.4,
                                    color: t.ink)),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat(this.value, this.label);

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) => Expanded(
        child: Column(
          children: [
            Text(value,
                style:
                    const TextStyle(fontWeight: FontWeight.w600, fontSize: 18)),
            Text(label,
                style: const TextStyle(fontSize: 12, color: AppColors.inkMute)),
          ],
        ),
      );
}

class _ProfileButton extends StatelessWidget {
  const _ProfileButton(this.label, {required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(0, 44),
          foregroundColor: AppColors.ink,
          backgroundColor: AppColors.paperRaised,
          side: const BorderSide(color: AppColors.lineStrong),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),
        child: Text(label),
      );
}
