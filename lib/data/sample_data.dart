import 'package:flutter/material.dart';

import '../theme.dart';

enum SourceType { quran, hadith }

/// Every post carries a source: a Quran ayah or a hadith reference.
class Source {
  const Source(this.type, this.reference, {this.checked = true});

  final SourceType type;
  final String reference;

  /// True once a reviewer has checked the source.
  final bool checked;

  String get label =>
      '${type == SourceType.quran ? 'Quran' : 'Hadith'} · $reference';
}

class Author {
  const Author(this.name, this.initials, this.color, {this.subtitle = ''});

  final String name;
  final String initials;
  final Color color;
  final String subtitle;
}

class Comment {
  const Comment(this.author, this.time, this.text, {this.isUrdu = false});

  final Author author;
  final String time;
  final String text;
  final bool isUrdu;
}

class Post {
  const Post({
    required this.id,
    required this.author,
    required this.time,
    required this.topic,
    required this.source,
    this.arabic,
    this.translation,
    this.urdu,
    this.caption = '',
    this.isReel = false,
    this.reelTitleUrdu,
    this.likes = 0,
    this.comments = const [],
    this.commentCount = 0,
  });

  final String id;
  final Author author;
  final String time;
  final String topic;
  final Source source;
  final String? arabic;
  final String? translation;
  final String? urdu;
  final String caption;
  final bool isReel;
  final String? reelTitleUrdu;
  final int likes;
  final List<Comment> comments;
  final int commentCount;
}

class Topic {
  const Topic(this.label, this.arabic, this.background, this.ink);

  final String label;
  final String arabic;
  final Color background;
  final Color ink;
}

class QaswaApp {
  const QaswaApp(this.name, this.letter, this.description, this.color, this.url);

  final String name;
  final String letter;
  final String description;
  final Color color;
  final String url;
}

// ---------------------------------------------------------------------------
// Sample content. Names and counts are placeholders; references are real and
// should still be checked by a scholar before launch.
// ---------------------------------------------------------------------------

const maryam = Author('Maryam Siddiqui', 'M', AppColors.brandTint);
const dadaJaan = Author(
  'Dada Jaan & Ahmad',
  'AQ',
  AppColors.teal,
  subtitle: 'Al-Qaswa original',
);
const me = Author('Abdullah Khan', 'A', AppColors.brandTint);

const _yusuf = Author('Yusuf', 'Y', AppColors.teal);
const _ayesha = Author('Ayesha', 'A', Color(0xFF6A4778));
const _bilal = Author('Bilal', 'B', Color(0xFF3E5A80));

const feedTopics = ['For you', 'Duas', 'Quran', 'Manners', 'Stories'];

const posts = <Post>[
  Post(
    id: 'ease',
    author: maryam,
    time: '2h',
    topic: 'Quran',
    source: Source(SourceType.quran, 'Ash-Sharh 94:5–6'),
    arabic: 'فَإِنَّ مَعَ الْعُسْرِ يُسْرًا ۝ إِنَّ مَعَ الْعُسْرِ يُسْرًا',
    translation:
        '“So surely with hardship comes ease. Surely with hardship comes ease.”',
    urdu: 'پس یقیناً مشکل کے ساتھ آسانی ہے',
    caption:
        'A reminder I needed this week. Whatever you are carrying, ease is already promised with it.',
    likes: 124,
    commentCount: 18,
    comments: [
      Comment(_yusuf, '1h', 'JazakAllahu khayran. Exactly what I needed today.'),
      Comment(_ayesha, '45m', 'سبحان اللہ، بہت خوبصورت یاد دہانی', isUrdu: true),
      Comment(_bilal, '20m',
          'Saving this. Ameen to everyone going through a hard time.'),
    ],
  ),
  Post(
    id: 'sleep-dua',
    author: dadaJaan,
    time: '5h',
    topic: 'Duas',
    source: Source(SourceType.hadith, 'Sahih al-Bukhari 6324'),
    arabic: 'بِاسْمِكَ اللَّهُمَّ أَمُوتُ وَأَحْيَا',
    translation: '“In Your name, O Allah, I die and I live.”',
    urdu: 'بیٹا، سونے سے پہلے یہ دعا پڑھا کرو',
    isReel: true,
    reelTitleUrdu: 'سونے سے پہلے کی دعا',
    likes: 2400,
    commentCount: 96,
  ),
  Post(
    id: 'smile',
    author: _ayesha,
    time: '1d',
    topic: 'Manners',
    source: Source(SourceType.hadith, 'Jami at-Tirmidhi 1956'),
    translation: '“Your smile in the face of your brother is charity.”',
    caption: 'Small sadaqah that costs nothing. Smile at someone today.',
    likes: 88,
    commentCount: 7,
  ),
];

const exploreTopics = <Topic>[
  Topic('Duas', 'دعاء', AppColors.brandTint, AppColors.brandDeep),
  Topic('Quran', 'قرآن', AppColors.tealTint, AppColors.teal),
  Topic('Manners', 'أدب', AppColors.paperDeep, Color(0xFF7A5A1E)),
  Topic('Stories', 'قصص', Color(0xFFEDE3F0), Color(0xFF6A4778)),
  Topic('Salah', 'صلاة', Color(0xFFE3EAF3), Color(0xFF3E5A80)),
  Topic('Family', 'أسرة', Color(0xFFF5E6E0), Color(0xFF9A4A36)),
];

const trendingTags = [
  '#MorningAdhkar',
  '#SurahAlKahf',
  '#SmileIsSadaqah',
  '#DadaJaanStories',
];

const qaswaApps = <QaswaApp>[
  QaswaApp('Salah', 'ص', 'Prayer times', AppColors.teal,
      'https://alqaswa.app/#salah'),
  QaswaApp('Qaswa', 'ق', 'Kids stories', AppColors.brand,
      'https://alqaswa.app/#qaswa'),
  QaswaApp('Hifz', 'ح', 'Quran hifz', Color(0xFF3E5A80),
      'https://alqaswa.app/#tibyan'),
  QaswaApp('Adhkar', 'ذ', 'Daily duas', Color(0xFF6A4778),
      'https://alqaswa.app/#adhkar'),
];

class ProfileTile {
  const ProfileTile(this.arabic, this.source, this.background, this.ink);

  final String arabic;
  final String source;
  final Color background;
  final Color ink;
}

const profileTiles = <ProfileTile>[
  ProfileTile('يُسْرًا', 'QURAN 94:5', AppColors.paperDeep, AppColors.ink),
  ProfileTile('فَاذْكُرُونِي', 'QURAN 2:152', AppColors.tealTint, Color(0xFF1F4A43)),
  ProfileTile('صَدَقَة', 'TIRMIDHI 1956', AppColors.brandTint, Color(0xFF6E4630)),
  ProfileTile('رَفِيق', 'BUKHARI 6927', Color(0xFFEDE3F0), Color(0xFF4F3459)),
  ProfileTile('خَيْرُكُمْ', 'BUKHARI 5027', Color(0xFFE3EAF3), Color(0xFF2E4561)),
  ProfileTile('بِاسْمِكَ', 'BUKHARI 6324', Color(0xFFF5E6E0), Color(0xFF7A3A2A)),
];

String compactCount(int n) =>
    n >= 1000 ? '${(n / 1000).toStringAsFixed(1)}k' : '$n';
