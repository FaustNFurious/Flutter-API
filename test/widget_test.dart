// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:api/models/anime.dart';

void main() {
  test('parses anime data returned by Jikan', () {
    final anime = Anime.fromJson({
      'title': 'Cowboy Bebop',
      'synopsis': 'A crew of bounty hunters travels through space.',
      'images': {
        'jpg': {'image_url': 'https://example.com/cowboy-bebop.jpg'},
      },
    });

    expect(anime.title, 'Cowboy Bebop');
    expect(anime.synopsis, 'A crew of bounty hunters travels through space.');
    expect(anime.imageUrl, 'https://example.com/cowboy-bebop.jpg');
  });

  test('allows optional anime data to be absent', () {
    final anime = Anime.fromJson({'title': 'Unknown'});

    expect(anime.title, 'Unknown');
    expect(anime.synopsis, isNull);
    expect(anime.imageUrl, isNull);
  });
}
