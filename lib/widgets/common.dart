import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../theme.dart';

class Avatar extends StatelessWidget {
  const Avatar(this.author, {super.key, this.size = 40});

  final Author author;
  final double size;

  @override
  Widget build(BuildContext context) {
    final light = author.color.computeLuminance() > 0.5;
    return CircleAvatar(
      radius: size / 2,
      backgroundColor: author.color,
      child: Text(
        author.initials,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: size * 0.36,
          color: light ? AppColors.brandDeep : AppColors.paperRaised,
        ),
      ),
    );
  }
}

/// Green "Source checked" pill shown once a reviewer approved the source.
class CheckedBadge extends StatelessWidget {
  const CheckedBadge({super.key, this.label = 'Source checked'});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.tealTint,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.verified_user_outlined,
              size: 14, color: AppColors.teal),
          const SizedBox(width: 4),
          Text(label,
              style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: AppColors.teal)),
        ],
      ),
    );
  }
}

/// The source reference (Quran ayah or hadith) shown on every post.
class SourceChip extends StatelessWidget {
  const SourceChip(this.source, {super.key, this.filled = true});

  final Source source;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    final row = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.menu_book_outlined,
            size: 14, color: AppColors.brandDeep),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            source.label,
            style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.brandDeep),
          ),
        ),
      ],
    );
    if (!filled) return row;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.paperRaised,
        borderRadius: BorderRadius.circular(999),
      ),
      child: row,
    );
  }
}

/// Arabic text with translation and source, on a warm card.
class AyahCard extends StatelessWidget {
  const AyahCard(this.post, {super.key, this.large = false});

  final Post post;
  final bool large;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 22),
      decoration: BoxDecoration(
        color: AppColors.paperDeep,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          if (post.arabic != null)
            Text(
              post.arabic!,
              textAlign: TextAlign.center,
              textDirection: TextDirection.rtl,
              style: AppText.arabic.copyWith(fontSize: large ? 28 : 26),
            ),
          if (post.translation != null) ...[
            const SizedBox(height: 6),
            Text(
              post.translation!,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: AppText.serif,
                fontSize: 17,
                height: 1.45,
                color: AppColors.ink,
              ),
            ),
          ],
          if (large && post.urdu != null) ...[
            const SizedBox(height: 6),
            Text(post.urdu!,
                textAlign: TextAlign.center,
                textDirection: TextDirection.rtl,
                style: AppText.urdu),
          ],
          if (!large) ...[
            const SizedBox(height: 12),
            SourceChip(post.source),
          ],
        ],
      ),
    );
  }
}

class SectionLabel extends StatelessWidget {
  const SectionLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Text(text.toUpperCase(), style: AppText.sectionLabel),
      );
}

/// A pill-shaped choice chip in the Al-Qaswa style.
class PillChip extends StatelessWidget {
  const PillChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: selected,
      button: true,
      child: Material(
        color: selected ? AppColors.ink : AppColors.paperRaised,
        shape: StadiumBorder(
          side: BorderSide(color: selected ? AppColors.ink : AppColors.line),
        ),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 40),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Center(
                widthFactor: 1,
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: selected ? AppColors.paperRaised : AppColors.inkSoft,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Simple drawn night scene used as a reel thumbnail / background
/// until real videos are added.
class NightScene extends StatelessWidget {
  const NightScene({super.key, this.large = false});

  final bool large;

  @override
  Widget build(BuildContext context) =>
      CustomPaint(painter: _NightScenePainter(large), child: const SizedBox.expand());
}

class _NightScenePainter extends CustomPainter {
  _NightScenePainter(this.large);

  final bool large;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    canvas.drawRect(Offset.zero & size, Paint()..color = AppColors.nightSky);

    // Crescent moon.
    final r = large ? 32.0 : 20.0;
    final moon = Offset(w - (large ? 90 : 56), large ? 150 : 46);
    canvas.drawCircle(moon, r, Paint()..color = AppColors.brandTint);
    canvas.drawCircle(moon.translate(r * 0.5, -r * 0.3), r,
        Paint()..color = AppColors.nightSky);

    // Stars.
    final star = Paint()..color = AppColors.brandTint;
    for (final p in [
      const Offset(0.15, 0.12),
      const Offset(0.36, 0.22),
      const Offset(0.56, 0.09),
      const Offset(0.25, 0.32),
    ]) {
      canvas.drawCircle(Offset(p.dx * w, p.dy * h), 1.6, star);
    }

    if (large) {
      // A small house with a lit window.
      final house = Paint()..color = const Color(0xFF3B2A20);
      final baseTop = h * 0.48;
      canvas.drawRect(
          Rect.fromLTWH(w * 0.25, baseTop, w * 0.5, h * 0.2), house);
      canvas.drawPath(
        Path()
          ..moveTo(w * 0.2, baseTop)
          ..lineTo(w * 0.5, baseTop - h * 0.09)
          ..lineTo(w * 0.8, baseTop)
          ..close(),
        house,
      );
      canvas.drawRRect(
        RRect.fromRectAndCorners(
          Rect.fromLTWH(w * 0.45, baseTop + h * 0.05, w * 0.1, h * 0.06),
          topLeft: const Radius.circular(20),
          topRight: const Radius.circular(20),
        ),
        Paint()..color = const Color(0xFFE9B872),
      );
    }

    // Dune.
    final dune = Rect.fromLTWH(
        -w * 0.2, h * (large ? 0.62 : 0.6), w * 1.4, h * (large ? 0.8 : 0.9));
    canvas.drawOval(dune, Paint()..color = large ? AppColors.brandDeep : AppColors.brand);
  }

  @override
  bool shouldRepaint(covariant _NightScenePainter old) => old.large != large;
}
