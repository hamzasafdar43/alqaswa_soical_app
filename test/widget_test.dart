import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:social_app/main.dart';

void main() {
  testWidgets('home feed shows posts with sources', (tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    await tester.pumpWidget(const AlQaswaSocialApp());

    expect(find.text('Al-Qaswa'), findsOneWidget);
    expect(find.text('Maryam Siddiqui'), findsOneWidget);
    expect(find.text('Quran · Ash-Sharh 94:5–6'), findsOneWidget);
  });

  testWidgets('tabs switch between screens', (tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    await tester.pumpWidget(const AlQaswaSocialApp());

    await tester.tap(find.text('Explore').last);
    await tester.pumpAndSettle();
    expect(find.text('More from Al-Qaswa'.toUpperCase()), findsOneWidget);

    await tester.tap(find.text('Profile').last);
    await tester.pumpAndSettle();
    expect(find.text('Abdullah Khan'), findsOneWidget);

    await tester.tap(find.text('Reels').last);
    await tester.pumpAndSettle();
    expect(find.text('SOURCE · Sahih al-Bukhari 6324'), findsOneWidget);
  });

  testWidgets('create post requires a source', (tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    await tester.pumpWidget(const AlQaswaSocialApp());

    await tester.tap(find.text('Create'));
    await tester.pumpAndSettle();
    expect(find.text('New post'), findsOneWidget);

    await tester.tap(find.text('Send'));
    await tester.pumpAndSettle();
    expect(find.text('Required'), findsWidgets);
    expect(find.text('New post'), findsOneWidget);
  });

  testWidgets('opening a post shows comments', (tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    await tester.pumpWidget(const AlQaswaSocialApp());

    await tester.ensureVisible(find.text('18'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('18'));
    await tester.pumpAndSettle();
    expect(find.text('Post'), findsOneWidget);

    final list = find
        .descendant(
            of: find.byType(ListView).last, matching: find.byType(Scrollable))
        .first;
    await tester.scrollUntilVisible(find.text('18 comments'), 200,
        scrollable: list);
    final firstComment =
        find.text('JazakAllahu khayran. Exactly what I needed today.');
    await tester.scrollUntilVisible(firstComment, 200, scrollable: list);
    expect(firstComment, findsOneWidget);
  });
}
