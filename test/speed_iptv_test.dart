import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:speed_iptv/main.dart';

void main() {
  group('URL normalization & Xtream URI builder', () {
    test('normalizeServerUrl adds scheme, trims whitespace, and strips trailing slashes', () {
      expect(normalizeServerUrl('  example.com:8080///  '), 'http://example.com:8080');
      expect(normalizeServerUrl('https://iptv.test:8443/'), 'https://iptv.test:8443');
      expect(normalizeServerUrl('   '), '');
    });

    test('buildXtreamApiUri encodes special characters in credentials', () {
      final uri = buildXtreamApiUri(
        'example.com:8080/',
        'user name&1',
        'p@ss+word#2',
        extraParams: {'action': 'get_vod_info', 'vod_id': '123'},
      );
      expect(uri.scheme, 'http');
      expect(uri.host, 'example.com');
      expect(uri.port, 8080);
      expect(uri.path, '/player_api.php');
      expect(uri.queryParameters['username'], 'user name&1');
      expect(uri.queryParameters['password'], 'p@ss+word#2');
      expect(uri.queryParameters['action'], 'get_vod_info');
      expect(uri.queryParameters['vod_id'], '123');
    });
  });

  group('formatExpDate & formatDuration', () {
    test('handles unlimited/empty/zero expiration dates', () {
      expect(formatExpDate(null), 'Unlimited');
      expect(formatExpDate(''), 'Unlimited');
      expect(formatExpDate('0'), 'Unlimited');
      expect(formatExpDate('null', unlimitedLabel: 'غير محدود'), 'غير محدود');
    });

    test('formats valid unix timestamp', () {
      final ts = DateTime.utc(2027, 12, 31, 12, 0).millisecondsSinceEpoch ~/ 1000;
      expect(formatExpDate(ts), 'Dec 31, 2027');
    });

    test('formats durations with and without hours', () {
      expect(formatDuration(const Duration(seconds: -5)), '00:00');
      expect(formatDuration(const Duration(minutes: 4, seconds: 9)), '04:09');
      expect(formatDuration(const Duration(hours: 2, minutes: 5, seconds: 7)), '2:05:07');
    });
  });

  group('parseM3uPlaylist', () {
    test('parses live channels, radio stations, groups, and resets metadata', () {
      const sample = '''
#EXTM3U
#EXTINF:-1 tvg-logo="https://img/news.png" group-title="News", World News HD
  http://stream.example.com/live/1.ts  
#EXTINF:-1 tvg-logo='https://img/fm.png' group-title='Arabic FM', Cairo Radio
https://stream.example.com/radio/2.mp3
http://stream.example.com/live/3.ts
''';
      final result = parseM3uPlaylist(sample);
      expect(result.live.length, 2);
      expect(result.radio.length, 1);

      expect(result.live[0].name, 'World News HD');
      expect(result.live[0].logo, 'https://img/news.png');
      expect(result.live[0].categoryId, 'News');
      expect(result.live[0].url, 'http://stream.example.com/live/1.ts');

      expect(result.radio[0].name, 'Cairo Radio');
      expect(result.radio[0].logo, 'https://img/fm.png');
      expect(result.radio[0].category, 'radio');

      // Entry without #EXTINF must not inherit previous channel's logo/group.
      expect(result.live[1].logo, '');
      expect(result.live[1].categoryId, 'Other');
    });
  });

  group('buildColorFilterMatrix', () {
    test('returns identity matrix at default values', () {
      final m = buildColorFilterMatrix(brightness: 1.0, contrast: 1.0, saturation: 1.0);
      expect(m.length, 20);
      expect(m[0], closeTo(1.0, 1e-6));
      expect(m[6], closeTo(1.0, 1e-6));
      expect(m[12], closeTo(1.0, 1e-6));
      expect(m[18], closeTo(1.0, 1e-6));
      expect(m[4], closeTo(0.0, 1e-6));
      expect(m[9], closeTo(0.0, 1e-6));
      expect(m[14], closeTo(0.0, 1e-6));
    });

    test('applies saturation=0 grayscale luminance weights and brightness offset', () {
      final m = buildColorFilterMatrix(brightness: 1.2, contrast: 1.0, saturation: 0.0);
      expect(m[0], closeTo(0.2126, 1e-6));
      expect(m[1], closeTo(0.7152, 1e-6));
      expect(m[2], closeTo(0.0722, 1e-6));
      expect(m[4], closeTo(51.0, 1e-4));
    });
  });

  group('filterPlayablePlaylist', () {
    test('excludes series and empty URLs', () {
      final items = [
        IptvItem(id: '1', name: 'Live', url: 'http://a/1.ts', logo: '', category: 'live', categoryId: '1'),
        IptvItem(id: '2', name: 'Series', url: '', logo: '', category: 'series', categoryId: '2'),
        IptvItem(id: '3', name: 'Empty Film', url: '', logo: '', category: 'film', categoryId: '3'),
        IptvItem(id: '4', name: 'Film', url: 'http://a/4.mp4', logo: '', category: 'film', categoryId: '3'),
      ];
      final playable = filterPlayablePlaylist(items);
      expect(playable.map((e) => e.id).toList(), ['1', '4']);
    });
  });

  group('Translations', () {
    test('all languages define the exact same keys', () {
      final baseKeys = kLang['ar']!.keys.toSet();
      for (final entry in kLang.entries) {
        expect(entry.value.keys.toSet(), baseKeys, reason: 'Mismatch for locale ${entry.key}');
      }
    });

    test('Turkish screens_used no longer hardcodes duplicate 0', () {
      expect(kLang['tr']!['screens_used']!.contains('0'), isFalse);
      expect(kLang['tr']!['screens_fmt']!.contains('{active}'), isTrue);
      expect(kLang['tr']!['screens_fmt']!.contains('{max}'), isTrue);
    });
  });

  testWidgets('HomeScreen renders without errors', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({'lang': 'en'});
    tester.view.physicalSize = const Size(1280, 720);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const SpeedIptvApp());
    await tester.pump();

    expect(find.text('Speed iptv'), findsOneWidget);
    expect(find.text('Live TV'), findsOneWidget);
    expect(find.text('Films'), findsOneWidget);
    expect(find.text('Series'), findsOneWidget);
    expect(find.text('Radio'), findsOneWidget);
    expect(find.text('Favorites'), findsOneWidget);
  });
}
