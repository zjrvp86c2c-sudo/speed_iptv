import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  MediaKit.ensureInitialized();
  runApp(const SpeedIptvApp());
}

// ======================= الترجمات (4 لغات) =======================
const Map<String, Map<String, String>> kLang = {
  'ar': {
    'app': 'Speed iptv',
    'playlist': 'القائمة الحالية',
    'no_server': 'غير متصل',
    'active': 'نشط',
    'inactive': 'غير نشط',
    'screens_used': 'من 2 شاشات قيد الاستخدام',
    'live': 'بث مباشر',
    'films': 'أفلام',
    'series': 'مسلسلات',
    'radio': 'راديو',
    'favorites': 'المفضلة',
    'channels': 'قناة',
    'films_c': 'فيلم',
    'series_c': 'مسلسل',
    'stations': 'محطة',
    'items': 'عنصر',
    'saved': 'محفوظ',
    'refresh': 'تحديث',
    'servers': 'المستخدمين والسيرفرات',
    'search': 'بحث',
    'lang_btn': 'العربية (AR)',
    'wallpapers': 'الخلفية',
    'settings': 'الإعدادات',
    'footer': 'Speed iptv هو مشغل وسائط لا يتضمن أي قنوات أو أفلام أو اشتراكات.',
    'add_server': 'إضافة مستخدم / سيرفر',
    'save_connect': 'حفظ واتصال',
    'cancel': 'إلغاء',
    'server_url': 'رابط السيرفر (http://example.com:8080)',
    'username': 'اسم المستخدم (Username)',
    'password': 'كلمة المرور (Password)',
    'm3u_url': 'أو رابط M3U مباشر',
    'brightness': 'السطوع',
    'contrast': 'التباين',
    'saturation': 'التشبع',
    'enter_pin': 'أدخل رمز الحماية (PIN)',
    'wrong_pin': 'الرمز غير صحيح!',
    'change_pin': 'تغيير رمز الحماية',
    'new_pin': 'أدخل الرمز الجديد (4 أرقام)',
    'pin_changed': 'تم تغيير الرمز بنجاح',
    'empty': 'لا توجد عناصر في هذه الباقة',
    'all_cat': 'الكل',
    'search_hint': 'ابحث عن قناة، فيلم، مسلسل...',
    'search_cat': 'ابحث عن باقة...',
    'search_ch': 'ابحث عن قناة...',
    'reset_all': 'إلغاء القفل والإخفاء للكل',
    'speed_test': 'اختبار السرعة',
    'testing': 'جاري القياس...',
    'locked_list': 'القنوات المقفلة',
    'hidden_list': 'القنوات المخفية',
    'restore': 'إظهار',
    'unlock': 'فتح القفل',
    'no_items': 'القائمة فارغة',
    'watch_movie': 'تشغيل الفيلم',
    'no_plot': 'لا توجد نبذة متوفرة لهذا الفيلم من السيرفر.',
    'cast': 'الممثلين',
    'subtitles': 'الترجمة (Subtitles)',
    'sub_off': 'إيقاف الترجمة (Off)',
    'audio': 'لغة الصوت (Audio)',
    'no_tracks': 'لا توجد مسارات إضافية متوفرة',
    'press_back_again': 'اضغط رجوع مرة أخرى للخروج',
    'stream_format': 'صيغة البث',
    'time_format': 'نظام الوقت',
    'parental': 'الحماية الأبوية',
    'display': 'ألوان الشاشة',
    'about': 'حول التطبيق',
    'close': 'إغلاق',
    'fullscreen': 'ملء الشاشة',
    'no_epg': 'لا يوجد دليل برامج لهذه القناة',
    'format_12': '12 ساعة (ص / م)',
    'format_24': '24 ساعة',
    'connection_error': 'فشل الاتصال بالسيرفر، تحقق من الرابط والإنترنت',
    'invalid_credentials': 'بيانات الدخول غير صحيحة أو الحساب غير نشط',
    'connected_ok': 'تم الاتصال بنجاح',
    'server_required': 'يرجى إدخال بيانات Xtream أو رابط M3U',
    'disconnect': 'مسح السيرفر',
    'server_cleared': 'تم مسح بيانات السيرفر',
    'seasons': 'المواسم',
    'season': 'الموسم',
    'episodes': 'الحلقات',
    'episode': 'الحلقة',
    'no_episodes': 'لا توجد حلقات متوفرة لهذا المسلسل.',
    'play_error': 'تعذر تشغيل البث، يرجى المحاولة مرة أخرى',
    'retry': 'إعادة المحاولة',
    'unlimited': 'غير محدود',
    'reset_done': 'تم إلغاء القفل والإخفاء للكل',
    'speed_error': 'فشل اختبار السرعة',
    'lock': 'قفل',
    'hide': 'إخفاء',
    'screens_fmt': '{active} من {max} شاشات قيد الاستخدام',
  },
  'en': {
    'app': 'Speed iptv',
    'playlist': 'Current playlist',
    'no_server': 'Not connected',
    'active': 'Active',
    'inactive': 'Inactive',
    'screens_used': 'of 2 screens in use',
    'live': 'Live TV',
    'films': 'Films',
    'series': 'Series',
    'radio': 'Radio',
    'favorites': 'Favorites',
    'channels': 'channels',
    'films_c': 'films',
    'series_c': 'series',
    'stations': 'stations',
    'items': 'items',
    'saved': 'Saved',
    'refresh': 'Refresh',
    'servers': 'Users & Servers',
    'search': 'Search',
    'lang_btn': 'English (EN)',
    'wallpapers': 'Wallpaper',
    'settings': 'Settings',
    'footer': 'Speed iptv is a media player and does not include any channels, movies, or subscriptions.',
    'add_server': 'Add User / Server',
    'save_connect': 'Save & Connect',
    'cancel': 'Cancel',
    'server_url': 'Server URL (http://example.com:8080)',
    'username': 'Username',
    'password': 'Password',
    'm3u_url': 'Or Direct M3U URL',
    'brightness': 'Brightness',
    'contrast': 'Contrast',
    'saturation': 'Saturation',
    'enter_pin': 'Enter Parental PIN',
    'wrong_pin': 'Wrong PIN!',
    'change_pin': 'Change Parental PIN',
    'new_pin': 'Enter new 4-digit PIN',
    'pin_changed': 'PIN updated successfully',
    'empty': 'No items in this category',
    'all_cat': 'All',
    'search_hint': 'Search channels, films, series...',
    'search_cat': 'Search category...',
    'search_ch': 'Search channel...',
    'reset_all': 'Unlock & Unhide All',
    'speed_test': 'Speed Test',
    'testing': 'Testing...',
    'locked_list': 'Locked Channels',
    'hidden_list': 'Hidden Channels',
    'restore': 'Unhide',
    'unlock': 'Unlock',
    'no_items': 'List is empty',
    'watch_movie': 'Watch Movie',
    'no_plot': 'No description available for this movie.',
    'cast': 'Cast',
    'subtitles': 'Subtitles',
    'sub_off': 'Off',
    'audio': 'Audio Track',
    'no_tracks': 'No extra tracks available',
    'press_back_again': 'Press back again to exit',
    'stream_format': 'Stream Format',
    'time_format': 'Time Format',
    'parental': 'Parental Control',
    'display': 'Display Settings',
    'about': 'About App',
    'close': 'Close',
    'fullscreen': 'Full Screen',
    'no_epg': 'No programme guide for this channel',
    'format_12': '12-Hour (AM / PM)',
    'format_24': '24-Hour',
    'connection_error': 'Failed to connect. Check URL and internet connection.',
    'invalid_credentials': 'Invalid credentials or inactive account.',
    'connected_ok': 'Connected successfully',
    'server_required': 'Please enter Xtream credentials or an M3U URL',
    'disconnect': 'Clear Server',
    'server_cleared': 'Server data cleared',
    'seasons': 'Seasons',
    'season': 'Season',
    'episodes': 'Episodes',
    'episode': 'Episode',
    'no_episodes': 'No episodes available for this series.',
    'play_error': 'Unable to play stream. Please try again.',
    'retry': 'Retry',
    'unlimited': 'Unlimited',
    'reset_done': 'All channels unlocked and restored',
    'speed_error': 'Speed test failed',
    'lock': 'Lock',
    'hide': 'Hide',
    'screens_fmt': '{active} of {max} screens in use',
  },
  'nl': {
    'app': 'Speed iptv',
    'playlist': 'Huidige lijst',
    'no_server': 'Niet verbonden',
    'active': 'Actief',
    'inactive': 'Inactief',
    'screens_used': 'van 2 schermen actief',
    'live': 'Live TV',
    'films': 'Films',
    'series': 'Series',
    'radio': 'Radio',
    'favorites': 'Favorieten',
    'channels': 'zenders',
    'films_c': 'films',
    'series_c': 'series',
    'stations': 'zenders',
    'items': 'items',
    'saved': 'Opgeslagen',
    'refresh': 'Vernieuwen',
    'servers': 'Gebruikers & Servers',
    'search': 'Zoeken',
    'lang_btn': 'Nederlands (NL)',
    'wallpapers': 'Achtergrond',
    'settings': 'Instellingen',
    'footer': 'Speed iptv is een mediaspeler en bevat geen zenders, films of abonnementen.',
    'add_server': 'Server Toevoegen',
    'save_connect': 'Opslaan & Verbinden',
    'cancel': 'Annuleren',
    'server_url': 'Server URL (http://example.com:8080)',
    'username': 'Gebruikersnaam',
    'password': 'Wachtwoord',
    'm3u_url': 'Of directe M3U URL',
    'brightness': 'Helderheid',
    'contrast': 'Contrast',
    'saturation': 'Verzadiging',
    'enter_pin': 'Voer ouderlijke PIN in',
    'wrong_pin': 'Verkeerde PIN!',
    'change_pin': 'Ouderlijke PIN wijzigen',
    'new_pin': 'Nieuwe 4-cijferige PIN',
    'pin_changed': 'PIN succesvol gewijzigd',
    'empty': 'Geen items in deze groep',
    'all_cat': 'Alles',
    'search_hint': 'Zoek zenders, films, series...',
    'search_cat': 'Zoek categorie...',
    'search_ch': 'Zoek zender...',
    'reset_all': 'Alles ontgrendelen',
    'speed_test': 'Snelheidstest',
    'testing': 'Meten...',
    'locked_list': 'Vergrendelde zenders',
    'hidden_list': 'Verborgen zenders',
    'restore': 'Tonen',
    'unlock': 'Ontgrendelen',
    'no_items': 'Lijst is leeg',
    'watch_movie': 'Film Afspelen',
    'no_plot': 'Geen beschrijving beschikbaar.',
    'cast': 'Cast',
    'subtitles': 'Ondertiteling',
    'sub_off': 'Uit',
    'audio': 'Audio',
    'no_tracks': 'Geen extra sporen beschikbaar',
    'press_back_again': 'Druk nogmaals op terug om af te sluiten',
    'stream_format': 'Streamformaat',
    'time_format': 'Tijdformaat',
    'parental': 'Ouderlijk toezicht',
    'display': 'Beeldinstellingen',
    'about': 'Over app',
    'close': 'Sluiten',
    'fullscreen': 'Volledig scherm',
    'no_epg': 'Geen programmagids voor deze zender',
    'format_12': '12-uurs',
    'format_24': '24-uurs',
    'connection_error': 'Verbinding mislukt. Controleer URL en internet.',
    'invalid_credentials': 'Ongeldige inloggegevens of inactief account.',
    'connected_ok': 'Succesvol verbonden',
    'server_required': 'Vul Xtream-gegevens of een M3U-URL in',
    'disconnect': 'Server wissen',
    'server_cleared': 'Servergegevens gewist',
    'seasons': 'Seizoenen',
    'season': 'Seizoen',
    'episodes': 'Afleveringen',
    'episode': 'Aflevering',
    'no_episodes': 'Geen afleveringen beschikbaar voor deze serie.',
    'play_error': 'Kan stream niet afspelen. Probeer opnieuw.',
    'retry': 'Opnieuw',
    'unlimited': 'Onbeperkt',
    'reset_done': 'Alle zenders ontgrendeld en hersteld',
    'speed_error': 'Snelheidstest mislukt',
    'lock': 'Vergrendelen',
    'hide': 'Verbergen',
    'screens_fmt': '{active} van {max} schermen actief',
  },
  'tr': {
    'app': 'Speed iptv',
    'playlist': 'Mevcut liste',
    'no_server': 'Bağlı değil',
    'active': 'Aktif',
    'inactive': 'Pasif',
    'screens_used': '2 ekrandan kullanımda',
    'live': 'Canlı TV',
    'films': 'Filmler',
    'series': 'Diziler',
    'radio': 'Radyo',
    'favorites': 'Favoriler',
    'channels': 'kanal',
    'films_c': 'film',
    'series_c': 'dizi',
    'stations': 'istasyon',
    'items': 'öğe',
    'saved': 'Kayıtlı',
    'refresh': 'Yenile',
    'servers': 'Kullanıcılar & Sunucular',
    'search': 'Ara',
    'lang_btn': 'Türkçe (TR)',
    'wallpapers': 'Arka Plan',
    'settings': 'Ayarlar',
    'footer': 'Speed iptv bir medya oynatıcıdır, herhangi bir kanal, film veya abonelik içermez.',
    'add_server': 'Sunucu Ekle',
    'save_connect': 'Kaydet ve Bağlan',
    'cancel': 'İptal',
    'server_url': 'Sunucu URL (http://example.com:8080)',
    'username': 'Kullanıcı Adı',
    'password': 'Şifre',
    'm3u_url': 'Veya M3U Bağlantısı',
    'brightness': 'Parlaklık',
    'contrast': 'Kontrast',
    'saturation': 'Doygunluk',
    'enter_pin': 'Ebeveyn PIN kodunu girin',
    'wrong_pin': 'Hatalı PIN!',
    'change_pin': 'PIN Kodunu Değiştir',
    'new_pin': 'Yeni 4 haneli PIN',
    'pin_changed': 'PIN başarıyla değiştirildi',
    'empty': 'Bu kategoride içerik yok',
    'all_cat': 'Tümü',
    'search_hint': 'Kanal, film, dizi ara...',
    'search_cat': 'Kategori ara...',
    'search_ch': 'Kanal ara...',
    'reset_all': 'Tüm Kilitleri Kaldır',
    'speed_test': 'Hız Testi',
    'testing': 'Ölçülüyor...',
    'locked_list': 'Kilitli Kanallar',
    'hidden_list': 'Gizli Kanallar',
    'restore': 'Göster',
    'unlock': 'Kilidi Aç',
    'no_items': 'Liste boş',
    'watch_movie': 'Filmi İzle',
    'no_plot': 'Bu film için özet bulunamadı.',
    'cast': 'Oyuncular',
    'subtitles': 'Altyazı',
    'sub_off': 'Kapalı',
    'audio': 'Ses Dili',
    'no_tracks': 'Ek parça bulunamadı',
    'press_back_again': 'Çıkmak için tekrar geri tuşuna basın',
    'stream_format': 'Yayın Formatı',
    'time_format': 'Saat Formatı',
    'parental': 'Ebeveyn Kontrolü',
    'display': 'Ekran Ayarları',
    'about': 'Hakkında',
    'close': 'Kapat',
    'fullscreen': 'Tam Ekran',
    'no_epg': 'Bu kanal için yayın akışı yok',
    'format_12': '12 Saat',
    'format_24': '24 Saat',
    'connection_error': 'Sunucuya bağlanılamadı. URL ve interneti kontrol edin.',
    'invalid_credentials': 'Geçersiz kullanıcı bilgileri veya pasif hesap.',
    'connected_ok': 'Başarıyla bağlandı',
    'server_required': 'Lütfen Xtream bilgilerini veya M3U bağlantısını girin',
    'disconnect': 'Sunucuyu Temizle',
    'server_cleared': 'Sunucu verileri temizlendi',
    'seasons': 'Sezonlar',
    'season': 'Sezon',
    'episodes': 'Bölümler',
    'episode': 'Bölüm',
    'no_episodes': 'Bu dizi için bölüm bulunamadı.',
    'play_error': 'Yayın oynatılamıyor. Lütfen tekrar deneyin.',
    'retry': 'Tekrar Dene',
    'unlimited': 'Sınırsız',
    'reset_done': 'Tüm kilitler ve gizlemeler kaldırıldı',
    'speed_error': 'Hız testi başarısız',
    'lock': 'Kilitle',
    'hide': 'Gizle',
    'screens_fmt': '{max} ekrandan {active} kullanımda',
  },
};

// ======================= الخلفيات =======================
class AppWallpaper {
  final String name;
  final List<Color> colors;
  const AppWallpaper(this.name, this.colors);
}

const List<AppWallpaper> kWallpapers = [
  AppWallpaper('Browser Glow', [Color(0xFF6B2D96), Color(0xFF533483), Color(0xFF1F6E8C)]),
  AppWallpaper('Obsidian TV', [Color(0xFF070A12), Color(0xFF101935), Color(0xFF050810)]),
  AppWallpaper('Royal Purple', [Color(0xFF5D2D8A), Color(0xFF7B3FA0), Color(0xFF421E69)]),
  AppWallpaper('Midnight Blue', [Color(0xFF0A1D3D), Color(0xFF12366B), Color(0xFF071429)]),
  AppWallpaper('Dark Aurora', [Color(0xFF0F2027), Color(0xFF203A43), Color(0xFF2C5364)]),
  AppWallpaper('Velvet Rose', [Color(0xFF3E1338), Color(0xFF75265A), Color(0xFF240B24)]),
  AppWallpaper('Emerald Dark', [Color(0xFF0A2E2A), Color(0xFF115E59), Color(0xFF061A1E)]),
  AppWallpaper('Deep Carbon', [Color(0xFF111318), Color(0xFF1E222D), Color(0xFF0C0E12)]),
];

class IptvCategory {
  final String id;
  final String name;
  IptvCategory({required this.id, required this.name});
}

class IptvItem {
  final String id;
  final String streamId;
  final String name;
  final String url;
  final String logo;
  final String category; // live, film, series, radio
  final String categoryId;

  IptvItem({
    required this.id,
    this.streamId = '',
    required this.name,
    required this.url,
    required this.logo,
    required this.category,
    required this.categoryId,
  });
}

class IptvEpisode {
  final String id;
  final String title;
  final String season;
  final int episodeNum;
  final String containerExtension;
  final String duration;
  final String plot;
  final String image;

  IptvEpisode({
    required this.id,
    required this.title,
    required this.season,
    required this.episodeNum,
    required this.containerExtension,
    this.duration = '',
    this.plot = '',
    this.image = '',
  });
}

// ======================= دوال مساعدة قابلة للاختبار =======================
const Duration kHttpTimeout = Duration(seconds: 20);

String normalizeServerUrl(String raw) {
  var value = raw.trim();
  if (value.isEmpty) return '';
  if (!value.startsWith('http://') && !value.startsWith('https://')) {
    value = 'http://$value';
  }
  while (value.endsWith('/')) {
    value = value.substring(0, value.length - 1);
  }
  return value;
}

Uri buildXtreamApiUri(
  String serverUrl,
  String username,
  String password, {
  Map<String, String> extraParams = const {},
}) {
  final base = normalizeServerUrl(serverUrl);
  final parsed = Uri.parse('$base/player_api.php');
  return parsed.replace(
    queryParameters: {
      'username': username,
      'password': password,
      ...extraParams,
    },
  );
}

String formatExpDate(dynamic rawExpDate, {String unlimitedLabel = 'Unlimited'}) {
  if (rawExpDate == null) return unlimitedLabel;
  final text = rawExpDate.toString().trim();
  if (text.isEmpty || text == '0' || text.toLowerCase() == 'null') {
    return unlimitedLabel;
  }
  final seconds = int.tryParse(text);
  if (seconds == null || seconds <= 0) {
    return unlimitedLabel;
  }
  final dt = DateTime.fromMillisecondsSinceEpoch(seconds * 1000, isUtc: true).toLocal();
  const months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];
  return '${months[dt.month - 1]} ${dt.day}, ${dt.year}';
}

String formatDuration(Duration d) {
  final totalSeconds = d.inSeconds < 0 ? 0 : d.inSeconds;
  final h = totalSeconds ~/ 3600;
  final m = (totalSeconds % 3600) ~/ 60;
  final s = totalSeconds % 60;
  final mm = m.toString().padLeft(2, '0');
  final ss = s.toString().padLeft(2, '0');
  if (h > 0) return '$h:$mm:$ss';
  return '$mm:$ss';
}

/// Builds a 4x5 RGBA color filter matrix combining brightness, contrast, and saturation.
List<double> buildColorFilterMatrix({
  required double brightness,
  required double contrast,
  required double saturation,
}) {
  final b = (brightness - 1.0) * 255.0;
  final c = contrast;
  final s = saturation;
  final invSat = 1.0 - s;
  final rW = 0.2126 * invSat;
  final gW = 0.7152 * invSat;
  final bW = 0.0722 * invSat;

  return <double>[
    c * (rW + s), c * gW,       c * bW,       0, b,
    c * rW,       c * (gW + s), c * bW,       0, b,
    c * rW,       c * gW,       c * (bW + s), 0, b,
    0,            0,            0,            1, 0,
  ];
}

typedef ParsedM3uResult = ({
  List<IptvItem> live,
  List<IptvItem> radio,
  List<IptvCategory> categories,
});

ParsedM3uResult parseM3uPlaylist(String body) {
  final lines = const LineSplitter().convert(body);
  final List<IptvItem> live = [];
  final List<IptvItem> radio = [];
  final Map<String, IptvCategory> catMap = {};

  final logoRegex = RegExp(r'''tvg-logo=["']([^"']*)["']''', caseSensitive: false);
  final groupRegex = RegExp(r'''group-title=["']([^"']*)["']''', caseSensitive: false);

  String currentName = '';
  String currentLogo = '';
  String currentGroup = 'Other';
  int c = 0;

  for (final rawLine in lines) {
    final line = rawLine.trim();
    if (line.isEmpty) continue;

    if (line.startsWith('#EXTINF')) {
      final comma = line.lastIndexOf(',');
      currentName = comma != -1 ? line.substring(comma + 1).trim() : 'Channel ${c + 1}';
      if (currentName.isEmpty) currentName = 'Channel ${c + 1}';
      currentLogo = logoRegex.firstMatch(line)?.group(1)?.trim() ?? '';
      currentGroup = groupRegex.firstMatch(line)?.group(1)?.trim() ?? 'Other';
      if (currentGroup.isEmpty) currentGroup = 'Other';
      catMap.putIfAbsent(currentGroup, () => IptvCategory(id: currentGroup, name: currentGroup));
    } else if (line.startsWith('http://') || line.startsWith('https://')) {
      final grpLow = currentGroup.toLowerCase();
      final nmLow = currentName.toLowerCase();
      final isRadio = grpLow.contains('radio') ||
          grpLow.contains('fm') ||
          grpLow.contains('راديو') ||
          nmLow.contains('radio') ||
          nmLow.contains(' fm ');
      catMap.putIfAbsent(currentGroup, () => IptvCategory(id: currentGroup, name: currentGroup));
      final item = IptvItem(
        id: 'm3u_${c++}',
        name: currentName.isEmpty ? 'Channel $c' : currentName,
        url: line,
        logo: currentLogo,
        category: isRadio ? 'radio' : 'live',
        categoryId: currentGroup,
      );
      if (isRadio) {
        radio.add(item);
      } else {
        live.add(item);
      }
      // Reset metadata so entries without #EXTINF do not inherit stale values.
      currentName = '';
      currentLogo = '';
      currentGroup = 'Other';
    }
  }

  return (live: live, radio: radio, categories: catMap.values.toList());
}

List<IptvItem> filterPlayablePlaylist(List<IptvItem> items) {
  return items.where((e) => e.category != 'series' && e.url.isNotEmpty).toList();
}

// ======================= عنصر قابل للتركيز بالريموت =======================
class TvFocusable extends StatefulWidget {
  final Widget Function(bool isFocused) builder;
  final VoidCallback onTap;
  final BorderRadius borderRadius;
  final bool autofocus;

  const TvFocusable({
    super.key,
    required this.builder,
    required this.onTap,
    this.borderRadius = const BorderRadius.all(Radius.circular(24)),
    this.autofocus = false,
  });

  @override
  State<TvFocusable> createState() => _TvFocusableState();
}

class _TvFocusableState extends State<TvFocusable> {
  bool _isFocused = false;

  @override
  Widget build(BuildContext context) {
    return Focus(
      autofocus: widget.autofocus,
      onFocusChange: (focused) => setState(() => _isFocused = focused),
      onKeyEvent: (node, event) {
        if (event is KeyDownEvent &&
            (event.logicalKey == LogicalKeyboardKey.select ||
                event.logicalKey == LogicalKeyboardKey.enter ||
                event.logicalKey == LogicalKeyboardKey.gameButtonA)) {
          widget.onTap();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: _isFocused ? 1.04 : 1.0,
          duration: const Duration(milliseconds: 120),
          child: widget.builder(_isFocused),
        ),
      ),
    );
  }
}

// ======================= نافذة إدخال رمز الحماية (PIN) خاصة بالريموت =======================
Future<String?> showTvPinPadDialog(
  BuildContext context, {
  required String title,
  String? errorMessage,
  String cancelLabel = 'Cancel',
}) async {
  String entered = '';
  String error = errorMessage ?? '';

  return showDialog<String>(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (c, setP) {
        void addDigit(String d) {
          if (entered.length < 4) {
            setP(() {
              entered += d;
              error = '';
            });
          }
        }

        Widget keyBtn(String label, VoidCallback onTap, {Color? bg, bool auto = false}) {
          return TvFocusable(
            autofocus: auto,
            borderRadius: BorderRadius.circular(12),
            onTap: onTap,
            builder: (isF) => Container(
              width: 66,
              height: 50,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isF ? const Color(0xFF42C2F5) : (bg ?? Colors.white12),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isF ? Colors.white : Colors.transparent,
                  width: 2,
                ),
              ),
              child: Text(
                label,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ),
          );
        }

        return AlertDialog(
          backgroundColor: const Color(0xFF141826),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          title: Text(title, textAlign: TextAlign.center),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  4,
                  (i) => Container(
                    margin: const EdgeInsets.symmetric(horizontal: 6),
                    width: 22,
                    height: 22,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: i < entered.length ? const Color(0xFF42C2F5) : Colors.white24,
                    ),
                  ),
                ),
              ),
              if (error.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(error, style: const TextStyle(color: Colors.redAccent, fontSize: 13)),
              ],
              const SizedBox(height: 16),
              Column(
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      keyBtn('1', () => addDigit('1'), auto: true),
                      const SizedBox(width: 8),
                      keyBtn('2', () => addDigit('2')),
                      const SizedBox(width: 8),
                      keyBtn('3', () => addDigit('3')),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      keyBtn('4', () => addDigit('4')),
                      const SizedBox(width: 8),
                      keyBtn('5', () => addDigit('5')),
                      const SizedBox(width: 8),
                      keyBtn('6', () => addDigit('6')),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      keyBtn('7', () => addDigit('7')),
                      const SizedBox(width: 8),
                      keyBtn('8', () => addDigit('8')),
                      const SizedBox(width: 8),
                      keyBtn('9', () => addDigit('9')),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      keyBtn('⌫', () {
                        if (entered.isNotEmpty) {
                          setP(() => entered = entered.substring(0, entered.length - 1));
                        }
                      }, bg: Colors.redAccent.withValues(alpha: 0.45)),
                      const SizedBox(width: 8),
                      keyBtn('0', () => addDigit('0')),
                      const SizedBox(width: 8),
                      keyBtn('OK', () {
                        if (entered.length == 4) {
                          Navigator.pop(c, entered);
                        }
                      }, bg: Colors.green.withValues(alpha: 0.65)),
                    ],
                  ),
                ],
              ),
            ],
          ),
          actions: [
            TvFocusable(
              borderRadius: BorderRadius.circular(10),
              onTap: () => Navigator.pop(c, null),
              builder: (isF) => Container(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                decoration: BoxDecoration(
                  color: isF ? Colors.white24 : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(cancelLabel),
              ),
            ),
          ],
        );
      },
    ),
  );
}

class SpeedIptvApp extends StatelessWidget {
  const SpeedIptvApp({super.key});

  @override
  Widget build(BuildContext context) {
    final baseTheme = ThemeData.dark();
    return MaterialApp(
      title: 'Speed iptv',
      debugShowCheckedModeBanner: false,
      theme: baseTheme.copyWith(
        scaffoldBackgroundColor: const Color(0xFF1F1638),
        colorScheme: const ColorScheme.dark(primary: Color(0xFF22A7F0)),
        textTheme: baseTheme.textTheme.apply(
          fontFamily: GoogleFonts.cairo().fontFamily,
          bodyColor: Colors.white,
          displayColor: Colors.white,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String lang = 'ar';
  int wallpaperIndex = 0;
  double bgDim = 0.05;
  double brightness = 1.0;
  double contrast = 1.0;
  double saturation = 1.0;
  String pinCode = '0000';
  String streamFormat = 'ts'; // ts أو m3u8
  bool use24Hour = false;

  String serverUrl = '';
  String username = '';
  String password = '';
  String m3uUrl = '';
  String playlistName = '';
  String expDate = '';
  int activeCons = 0;
  int maxCons = 2;
  bool isConnected = false;
  bool isLoading = false;

  DateTime? _lastBackPress;

  List<IptvCategory> liveCats = [];
  List<IptvCategory> vodCats = [];
  List<IptvCategory> seriesCats = [];

  List<IptvItem> liveList = [];
  List<IptvItem> filmsList = [];
  List<IptvItem> seriesList = [];
  List<IptvItem> radioList = [];

  Set<String> favorites = {};
  Set<String> lockedIds = {};
  Set<String> hiddenIds = {};

  late Timer _clockTimer;
  DateTime _now = DateTime.now();

  String t(String key) => kLang[lang]?[key] ?? key;

  void _showMessage(String message, {Color backgroundColor = const Color(0xFF22A7F0)}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, textAlign: TextAlign.center),
        backgroundColor: backgroundColor,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _clockTimer = Timer.periodic(const Duration(seconds: 10), (_) {
      if (mounted) setState(() => _now = DateTime.now());
    });
    _loadPrefsAndConnect();
  }

  @override
  void dispose() {
    _clockTimer.cancel();
    super.dispose();
  }

  String _formatTime(DateTime d) {
    final m = d.minute.toString().padLeft(2, '0');
    if (use24Hour) {
      final h = d.hour.toString().padLeft(2, '0');
      return '$h:$m';
    }
    final h = d.hour;
    final h12 = h == 0 ? 12 : (h > 12 ? h - 12 : h);
    final suffix = lang == 'ar' ? (h >= 12 ? 'م' : 'ص') : (h >= 12 ? 'PM' : 'AM');
    return '$h12:$m $suffix';
  }

  String _formatDate(DateTime d) {
    const arDays = ['الإثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة', 'السبت', 'الأحد'];
    const arMonths = ['يناير', 'فبراير', 'مارس', 'أبريل', 'مايو', 'يونيو', 'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر'];
    if (lang == 'ar') {
      return '${arDays[d.weekday - 1]}، ${d.day} ${arMonths[d.month - 1]}';
    }
    return '${d.day}/${d.month}/${d.year}';
  }

  Future<void> _loadPrefsAndConnect() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('cache_liveCats');
    await prefs.remove('cache_vodCats');
    await prefs.remove('cache_seriesCats');
    await prefs.remove('cache_liveList');
    await prefs.remove('cache_radioList');
    await prefs.remove('cache_filmsList');
    await prefs.remove('cache_seriesList');

    setState(() {
      lang = prefs.getString('lang') ?? 'ar';
      if (!kLang.containsKey(lang)) lang = 'ar';
      wallpaperIndex = (prefs.getInt('wallpaperIndex') ?? 0).clamp(0, kWallpapers.length - 1);
      bgDim = prefs.getDouble('bgDim') ?? 0.05;
      brightness = prefs.getDouble('brightness') ?? 1.0;
      contrast = prefs.getDouble('contrast') ?? 1.0;
      saturation = prefs.getDouble('saturation') ?? 1.0;
      pinCode = prefs.getString('pinCode') ?? '0000';
      streamFormat = prefs.getString('streamFormat') ?? 'ts';
      use24Hour = prefs.getBool('use24Hour') ?? false;
      serverUrl = prefs.getString('serverUrl') ?? '';
      username = prefs.getString('username') ?? '';
      password = prefs.getString('password') ?? '';
      m3uUrl = prefs.getString('m3uUrl') ?? '';
      playlistName = prefs.getString('playlistName') ?? '';
      favorites = (prefs.getStringList('favorites') ?? []).toSet();
      lockedIds = (prefs.getStringList('lockedIds') ?? []).toSet();
      hiddenIds = (prefs.getStringList('hiddenIds') ?? []).toSet();
    });

    if (serverUrl.isNotEmpty && username.isNotEmpty) {
      _connectXtream();
    } else if (m3uUrl.isNotEmpty) {
      _connectM3u();
    }
  }

  Future<void> _savePrefs() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('lang', lang);
    await prefs.setInt('wallpaperIndex', wallpaperIndex);
    await prefs.setDouble('bgDim', bgDim);
    await prefs.setDouble('brightness', brightness);
    await prefs.setDouble('contrast', contrast);
    await prefs.setDouble('saturation', saturation);
    await prefs.setString('pinCode', pinCode);
    await prefs.setString('streamFormat', streamFormat);
    await prefs.setBool('use24Hour', use24Hour);
    await prefs.setString('playlistName', playlistName);
    await prefs.setStringList('favorites', favorites.toList());
    await prefs.setStringList('lockedIds', lockedIds.toList());
    await prefs.setStringList('hiddenIds', hiddenIds.toList());
  }

  Future<List<IptvCategory>> _fetchCats(String base, String action) async {
    try {
      final uri = buildXtreamApiUri(base, username, password, extraParams: {'action': action});
      final res = await http.get(uri).timeout(kHttpTimeout);
      if (res.statusCode == 200) {
        final decoded = jsonDecode(res.body);
        if (decoded is List) {
          return decoded
              .whereType<Map>()
              .map((e) => IptvCategory(
                    id: e['category_id']?.toString() ?? '0',
                    name: e['category_name']?.toString() ?? 'Other',
                  ))
              .toList();
        }
      }
    } catch (_) {}
    return [];
  }

  Future<void> _connectXtream() async {
    final base = normalizeServerUrl(serverUrl);
    if (base.isEmpty || username.trim().isEmpty) {
      _showMessage(t('server_required'), backgroundColor: Colors.orangeAccent);
      return;
    }

    setState(() => isLoading = true);
    try {
      final authUri = buildXtreamApiUri(base, username, password);
      final authRes = await http.get(authUri).timeout(kHttpTimeout);
      if (authRes.statusCode != 200) {
        throw Exception('HTTP ${authRes.statusCode}');
      }

      final authData = jsonDecode(authRes.body);
      final userInfo = authData is Map ? authData['user_info'] : null;
      if (userInfo is! Map) {
        throw Exception('Invalid server response');
      }

      final authFlag = userInfo['auth']?.toString();
      final statusStr = (userInfo['status'] ?? '').toString().toLowerCase();
      if (authFlag == '0' ||
          statusStr == 'disabled' ||
          statusStr == 'banned' ||
          statusStr == 'expired') {
        if (!mounted) return;
        setState(() {
          isConnected = false;
          isLoading = false;
        });
        _showMessage(t('invalid_credentials'), backgroundColor: Colors.redAccent);
        return;
      }

      final parsedExp = formatExpDate(userInfo['exp_date'], unlimitedLabel: t('unlimited'));
      final parsedActiveCons = int.tryParse(userInfo['active_cons']?.toString() ?? '') ?? 0;
      final parsedMaxCons = int.tryParse(userInfo['max_connections']?.toString() ?? '') ?? 1;

      final fetchedLiveCats = await _fetchCats(base, 'get_live_categories');
      final fetchedVodCats = await _fetchCats(base, 'get_vod_categories');
      final fetchedSeriesCats = await _fetchCats(base, 'get_series_categories');

      final List<IptvItem> newLive = [];
      final List<IptvItem> newRadio = [];
      final liveUri = buildXtreamApiUri(base, username, password, extraParams: {'action': 'get_live_streams'});
      final liveRes = await http.get(liveUri).timeout(kHttpTimeout);
      if (liveRes.statusCode == 200) {
        final decoded = jsonDecode(liveRes.body);
        if (decoded is List) {
          final catNameMap = {for (var c in fetchedLiveCats) c.id: c.name.toLowerCase()};
          for (final e in decoded) {
            if (e is! Map) continue;
            final id = e['stream_id']?.toString() ?? '';
            if (id.isEmpty) continue;
            final type = (e['stream_type'] ?? '').toString().toLowerCase();
            final catId = e['category_id']?.toString() ?? '0';
            final nameStr = (e['name'] ?? 'Channel').toString();
            final nameLower = nameStr.toLowerCase();
            final catName = catNameMap[catId] ?? '';

            final isRadio = type.contains('radio') ||
                catName.contains('radio') ||
                catName.contains('fm') ||
                catName.contains('راديو') ||
                nameLower.contains('radio') ||
                nameLower.contains(' fm ');

            final item = IptvItem(
              id: 'live_$id',
              streamId: id,
              name: nameStr,
              url: '$base/live/${Uri.encodeComponent(username)}/${Uri.encodeComponent(password)}/$id.$streamFormat',
              logo: (e['stream_icon'] ?? '').toString(),
              category: isRadio ? 'radio' : 'live',
              categoryId: catId,
            );
            if (isRadio) {
              newRadio.add(item);
            } else {
              newLive.add(item);
            }
          }
        }
      }

      List<IptvItem> newFilms = [];
      final vodUri = buildXtreamApiUri(base, username, password, extraParams: {'action': 'get_vod_streams'});
      final vodRes = await http.get(vodUri).timeout(kHttpTimeout);
      if (vodRes.statusCode == 200) {
        final decoded = jsonDecode(vodRes.body);
        if (decoded is List) {
          newFilms = decoded.whereType<Map>().map((e) {
            final id = e['stream_id']?.toString() ?? '';
            final ext = (e['container_extension'] ?? 'mp4').toString();
            return IptvItem(
              id: 'film_$id',
              streamId: id,
              name: (e['name'] ?? 'Film').toString(),
              url: '$base/movie/${Uri.encodeComponent(username)}/${Uri.encodeComponent(password)}/$id.$ext',
              logo: (e['stream_icon'] ?? '').toString(),
              category: 'film',
              categoryId: e['category_id']?.toString() ?? '0',
            );
          }).where((e) => e.streamId.isNotEmpty).toList();
        }
      }

      List<IptvItem> newSeries = [];
      final serUri = buildXtreamApiUri(base, username, password, extraParams: {'action': 'get_series'});
      final serRes = await http.get(serUri).timeout(kHttpTimeout);
      if (serRes.statusCode == 200) {
        final decoded = jsonDecode(serRes.body);
        if (decoded is List) {
          newSeries = decoded.whereType<Map>().map((e) {
            final id = e['series_id']?.toString() ?? '';
            return IptvItem(
              id: 'series_$id',
              streamId: id,
              name: (e['name'] ?? 'Series').toString(),
              url: '',
              logo: (e['cover'] ?? '').toString(),
              category: 'series',
              categoryId: e['category_id']?.toString() ?? '0',
            );
          }).where((e) => e.streamId.isNotEmpty).toList();
        }
      }

      if (!mounted) return;
      setState(() {
        serverUrl = base;
        liveCats = fetchedLiveCats;
        vodCats = fetchedVodCats;
        seriesCats = fetchedSeriesCats;
        liveList = newLive;
        radioList = newRadio;
        filmsList = newFilms;
        seriesList = newSeries;
        expDate = parsedExp;
        activeCons = parsedActiveCons;
        maxCons = parsedMaxCons > 0 ? parsedMaxCons : 1;
        isConnected = true;
        isLoading = false;
        playlistName = username;
      });
      await _savePrefs();
      _showMessage(t('connected_ok'), backgroundColor: Colors.green);
    } catch (_) {
      if (!mounted) return;
      setState(() {
        isConnected = false;
        isLoading = false;
      });
      _showMessage(t('connection_error'), backgroundColor: Colors.redAccent);
    }
  }

  Future<void> _connectM3u() async {
    final normalizedM3u = normalizeServerUrl(m3uUrl);
    if (normalizedM3u.isEmpty) {
      _showMessage(t('server_required'), backgroundColor: Colors.orangeAccent);
      return;
    }

    setState(() => isLoading = true);
    try {
      final res = await http.get(Uri.parse(normalizedM3u)).timeout(kHttpTimeout);
      if (res.statusCode == 200) {
        final parsed = parseM3uPlaylist(res.body);
        if (!mounted) return;
        setState(() {
          m3uUrl = normalizedM3u;
          liveList = parsed.live;
          radioList = parsed.radio;
          liveCats = parsed.categories;
          vodCats = [];
          seriesCats = [];
          filmsList = [];
          seriesList = [];
          expDate = t('unlimited');
          activeCons = 0;
          maxCons = 1;
          isConnected = parsed.live.isNotEmpty || parsed.radio.isNotEmpty;
          isLoading = false;
          playlistName = 'M3U Playlist';
        });
        await _savePrefs();
        if (isConnected) {
          _showMessage(t('connected_ok'), backgroundColor: Colors.green);
        } else {
          _showMessage(t('connection_error'), backgroundColor: Colors.redAccent);
        }
      } else {
        if (!mounted) return;
        setState(() {
          isConnected = false;
          isLoading = false;
        });
        _showMessage(t('connection_error'), backgroundColor: Colors.redAccent);
      }
    } catch (_) {
      if (!mounted) return;
      setState(() {
        isConnected = false;
        isLoading = false;
      });
      _showMessage(t('connection_error'), backgroundColor: Colors.redAccent);
    }
  }

  void _cycleLanguage() {
    const order = ['ar', 'en', 'nl', 'tr'];
    final next = order[(order.indexOf(lang) + 1) % order.length];
    setState(() => lang = next);
    _savePrefs();
  }

  void _openAddServerDialog() {
    final urlCtrl = TextEditingController(text: serverUrl);
    final userCtrl = TextEditingController(text: username);
    final passCtrl = TextEditingController(text: password);
    final m3uCtrl = TextEditingController(text: m3uUrl);

    Future<void> editFieldDialog(String title, TextEditingController ctrl, {bool isPass = false}) async {
      final tempCtrl = TextEditingController(text: ctrl.text);
      try {
        await showDialog(
          context: context,
          builder: (c2) => Directionality(
            textDirection: lang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
            child: AlertDialog(
              backgroundColor: const Color(0xFF141826),
              title: Text(title),
              content: TextField(
                controller: tempCtrl,
                autofocus: true,
                obscureText: isPass,
                decoration: const InputDecoration(border: OutlineInputBorder()),
              ),
              actions: [
                TextButton(onPressed: () => Navigator.pop(c2), child: Text(t('cancel'))),
                ElevatedButton(
                  onPressed: () {
                    ctrl.text = tempCtrl.text.trim();
                    Navigator.pop(c2);
                  },
                  child: const Text('OK'),
                ),
              ],
            ),
          ),
        );
      } finally {
        tempCtrl.dispose();
      }
    }

    Widget fieldRow(String label, TextEditingController ctrl, {bool isPass = false, bool auto = false}) {
      return StatefulBuilder(
        builder: (ctx, setR) => Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: TvFocusable(
            autofocus: auto,
            borderRadius: BorderRadius.circular(14),
            onTap: () async {
              await editFieldDialog(label, ctrl, isPass: isPass);
              if (ctx.mounted) setR(() {});
            },
            builder: (isFocused) => Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: isFocused
                    ? const Color(0xFF22A7F0).withValues(alpha: 0.28)
                    : Colors.white.withValues(alpha: 0.06),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: isFocused ? Colors.white : Colors.white24,
                  width: isFocused ? 2.5 : 1.0,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: const TextStyle(fontSize: 11, color: Colors.white60)),
                  const SizedBox(height: 4),
                  Text(
                    ctrl.text.isEmpty ? '...' : (isPass ? '•' * ctrl.text.length : ctrl.text),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 15, color: Colors.white, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    showDialog(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: lang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
        child: AlertDialog(
          backgroundColor: const Color(0xFF141826),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          title: Text(t('add_server')),
          content: SizedBox(
            width: 440,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  fieldRow(t('server_url'), urlCtrl, auto: true),
                  fieldRow(t('username'), userCtrl),
                  fieldRow(t('password'), passCtrl, isPass: true),
                  const Divider(height: 20, color: Colors.white24),
                  fieldRow(t('m3u_url'), m3uCtrl),
                ],
              ),
            ),
          ),
          actions: [
            TvFocusable(
              borderRadius: BorderRadius.circular(12),
              onTap: () async {
                final prefs = await SharedPreferences.getInstance();
                await prefs.remove('serverUrl');
                await prefs.remove('username');
                await prefs.remove('password');
                await prefs.remove('m3uUrl');
                await prefs.remove('playlistName');
                if (!mounted) return;
                setState(() {
                  serverUrl = '';
                  username = '';
                  password = '';
                  m3uUrl = '';
                  playlistName = '';
                  expDate = '';
                  activeCons = 0;
                  maxCons = 2;
                  isConnected = false;
                  liveCats = [];
                  vodCats = [];
                  seriesCats = [];
                  liveList = [];
                  filmsList = [];
                  seriesList = [];
                  radioList = [];
                });
                if (ctx.mounted) Navigator.pop(ctx);
                _showMessage(t('server_cleared'), backgroundColor: Colors.orangeAccent);
              },
              builder: (isF) => Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: isF ? Colors.redAccent : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  t('disconnect'),
                  style: TextStyle(color: isF ? Colors.white : Colors.redAccent),
                ),
              ),
            ),
            TvFocusable(
              borderRadius: BorderRadius.circular(12),
              onTap: () => Navigator.pop(ctx),
              builder: (isF) => Container(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                decoration: BoxDecoration(
                  color: isF ? Colors.white24 : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(t('cancel')),
              ),
            ),
            TvFocusable(
              borderRadius: BorderRadius.circular(12),
              onTap: () async {
                final newServer = normalizeServerUrl(urlCtrl.text);
                final newUser = userCtrl.text.trim();
                final newPass = passCtrl.text.trim();
                final newM3u = normalizeServerUrl(m3uCtrl.text);

                if ((newServer.isEmpty || newUser.isEmpty) && newM3u.isEmpty) {
                  _showMessage(t('server_required'), backgroundColor: Colors.orangeAccent);
                  return;
                }

                final prefs = await SharedPreferences.getInstance();
                serverUrl = newServer;
                username = newUser;
                password = newPass;
                m3uUrl = newM3u;
                await prefs.setString('serverUrl', serverUrl);
                await prefs.setString('username', username);
                await prefs.setString('password', password);
                await prefs.setString('m3uUrl', m3uUrl);
                if (ctx.mounted) Navigator.pop(ctx);
                if (serverUrl.isNotEmpty && username.isNotEmpty) {
                  _connectXtream();
                } else if (m3uUrl.isNotEmpty) {
                  _connectM3u();
                }
              },
              builder: (isF) => Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                  color: isF ? const Color(0xFF42C2F5) : const Color(0xFF1A8FE3),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: isF ? Colors.white : Colors.transparent, width: 2),
                ),
                child: Text(t('save_connect'), style: const TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    ).whenComplete(() {
      urlCtrl.dispose();
      userCtrl.dispose();
      passCtrl.dispose();
      m3uCtrl.dispose();
    });
  }

  void _openWallpapersDialog() {
    showDialog(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (ctx, setD) => Directionality(
          textDirection: lang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
          child: AlertDialog(
            backgroundColor: const Color(0xFF141826),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
            title: Text(t('wallpapers')),
            content: SizedBox(
              width: 420,
              child: GridView.builder(
                shrinkWrap: true,
                itemCount: kWallpapers.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                  childAspectRatio: 1.4,
                ),
                itemBuilder: (_, i) {
                  final w = kWallpapers[i];
                  final selected = i == wallpaperIndex;
                  return TvFocusable(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () {
                      setState(() => wallpaperIndex = i);
                      setD(() {});
                      _savePrefs();
                    },
                    builder: (isFocused) => Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        gradient: LinearGradient(colors: w.colors),
                        border: isFocused
                            ? Border.all(color: Colors.white, width: 3)
                            : (selected ? Border.all(color: const Color(0xFF42C2F5), width: 2) : null),
                      ),
                      child: Center(
                        child: Text(w.name.split(' ').last,
                            style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                      ),
                    ),
                  );
                },
              ),
            ),
            actions: [
              TvFocusable(
                borderRadius: BorderRadius.circular(12),
                onTap: () => Navigator.pop(ctx),
                builder: (isF) => Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  decoration: BoxDecoration(
                    color: isF ? const Color(0xFF22A7F0) : Colors.white12,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text('OK'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ======================= شاشة الإعدادات الجديدة (بنفس نظام المربعات) =======================
  void _openSettingsScreen() {
    final allItems = [...liveList, ...filmsList, ...seriesList, ...radioList];
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Directionality(
          textDirection: lang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
          child: SettingsGridScreen(
            lang: lang,
            wallpaperColors: kWallpapers[wallpaperIndex].colors,
            streamFormat: streamFormat,
            use24Hour: use24Hour,
            brightness: brightness,
            contrast: contrast,
            saturation: saturation,
            pinCode: pinCode,
            allItems: allItems,
            lockedIds: lockedIds,
            hiddenIds: hiddenIds,
            t: t,
            onStreamFormatChanged: (fmt) {
              setState(() => streamFormat = fmt);
              _savePrefs();
              if (serverUrl.isNotEmpty && username.isNotEmpty) {
                _connectXtream();
              }
            },
            onTimeFormatChanged: (is24) {
              setState(() => use24Hour = is24);
              _savePrefs();
            },
            onCycleLanguage: () {
              _cycleLanguage();
            },
            onDisplayChanged: (b, c, s) {
              setState(() {
                brightness = b;
                contrast = c;
                saturation = s;
              });
              _savePrefs();
            },
            onChangePin: (newPin) {
              setState(() => pinCode = newPin);
              _savePrefs();
            },
            onUnlockItem: (id) {
              setState(() => lockedIds.remove(id));
              _savePrefs();
            },
            onUnhideItem: (id) {
              setState(() => hiddenIds.remove(id));
              _savePrefs();
            },
            onResetAll: () {
              setState(() {
                lockedIds.clear();
                hiddenIds.clear();
              });
              _savePrefs();
            },
          ),
        ),
      ),
    );
  }

  Future<void> _openSearchResultItem(IptvItem item, List<IptvItem> results) async {
    if (lockedIds.contains(item.id)) {
      final entered = await showTvPinPadDialog(
        context,
        title: t('enter_pin'),
        cancelLabel: t('cancel'),
      );
      if (entered == null) return;
      if (entered != pinCode) {
        _showMessage(t('wrong_pin'), backgroundColor: Colors.redAccent);
        return;
      }
    }
    if (!mounted) return;

    if (item.category == 'film') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => Directionality(
            textDirection: lang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
            child: MovieDetailsScreen(
              item: item,
              serverUrl: serverUrl,
              username: username,
              password: password,
              brightness: brightness,
              contrast: contrast,
              saturation: saturation,
              isFavorite: favorites.contains(item.id),
              t: t,
              onToggleFavorite: () {
                setState(() => favorites.contains(item.id)
                    ? favorites.remove(item.id)
                    : favorites.add(item.id));
                _savePrefs();
              },
            ),
          ),
        ),
      );
      return;
    }

    if (item.category == 'series') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => Directionality(
            textDirection: lang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
            child: SeriesDetailsScreen(
              item: item,
              serverUrl: serverUrl,
              username: username,
              password: password,
              brightness: brightness,
              contrast: contrast,
              saturation: saturation,
              isFavorite: favorites.contains(item.id),
              t: t,
              onToggleFavorite: () {
                setState(() => favorites.contains(item.id)
                    ? favorites.remove(item.id)
                    : favorites.add(item.id));
                _savePrefs();
              },
            ),
          ),
        ),
      );
      return;
    }

    final playable = filterPlayablePlaylist(results);
    final idx = playable.indexWhere((e) => e.id == item.id);
    if (idx < 0) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Directionality(
          textDirection: lang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
          child: PlayerScreen(
            playlist: playable,
            initialIndex: idx,
            brightness: brightness,
            contrast: contrast,
            saturation: saturation,
            t: t,
          ),
        ),
      ),
    );
  }

  void _openSearchDialog() {
    final all = [...liveList, ...filmsList, ...seriesList, ...radioList]
        .where((e) => !hiddenIds.contains(e.id))
        .toList();
    String query = '';
    showDialog(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (ctx, setD) {
          final results = query.isEmpty
              ? all.take(25).toList()
              : all.where((e) => e.name.toLowerCase().contains(query.toLowerCase())).take(50).toList();
          return Directionality(
            textDirection: lang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
            child: AlertDialog(
              backgroundColor: const Color(0xFF141826),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
              title: TextField(
                decoration: InputDecoration(hintText: t('search_hint'), prefixIcon: const Icon(Icons.search)),
                onChanged: (v) => setD(() => query = v),
              ),
              content: SizedBox(
                width: 420,
                height: 300,
                child: results.isEmpty
                    ? Center(child: Text(t('no_items'), style: const TextStyle(color: Colors.white60)))
                    : ListView.builder(
                        itemCount: results.length,
                        itemBuilder: (_, i) {
                          final item = results[i];
                          final icon = switch (item.category) {
                            'film' => Icons.movie_creation_outlined,
                            'series' => Icons.video_library_outlined,
                            'radio' => Icons.radio_rounded,
                            _ => Icons.live_tv_rounded,
                          };
                          return ListTile(
                            leading: Icon(icon, color: const Color(0xFF22A7F0)),
                            title: Text(item.name, maxLines: 1, overflow: TextOverflow.ellipsis),
                            trailing: lockedIds.contains(item.id)
                                ? const Icon(Icons.lock, color: Colors.redAccent, size: 16)
                                : null,
                            onTap: () {
                              Navigator.pop(ctx);
                              _openSearchResultItem(item, results);
                            },
                          );
                        },
                      ),
              ),
            ),
          );
        },
      ),
    );
  }

  void _openCategoryScreen(String title, List<IptvCategory> cats, List<IptvItem> items,
      {bool isPoster = false, bool isLivePreview = false}) {
    final visible = items.where((e) => !hiddenIds.contains(e.id)).toList();
    if (isLivePreview) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => Directionality(
            textDirection: lang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
            child: LiveTvSplitScreen(
              title: title,
              categories: cats,
              items: visible,
              favorites: favorites,
              lockedIds: lockedIds,
              pinCode: pinCode,
              t: t,
              brightness: brightness,
              contrast: contrast,
              saturation: saturation,
              wallpaperColors: kWallpapers[wallpaperIndex].colors,
              onToggleFavorite: (id) {
                setState(() => favorites.contains(id) ? favorites.remove(id) : favorites.add(id));
                _savePrefs();
              },
              onToggleLock: (id) {
                setState(() => lockedIds.contains(id) ? lockedIds.remove(id) : lockedIds.add(id));
                _savePrefs();
              },
              onHide: (id) {
                setState(() => hiddenIds.add(id));
                _savePrefs();
              },
              onOpenSettings: _openSettingsScreen,
            ),
          ),
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Directionality(
          textDirection: lang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
          child: CategoryScreen(
            title: title,
            categories: cats,
            items: visible,
            isPosterGrid: isPoster,
            favorites: favorites,
            lockedIds: lockedIds,
            pinCode: pinCode,
            serverUrl: serverUrl,
            username: username,
            password: password,
            t: t,
            brightness: brightness,
            contrast: contrast,
            saturation: saturation,
            onToggleFavorite: (id) {
              setState(() => favorites.contains(id) ? favorites.remove(id) : favorites.add(id));
              _savePrefs();
            },
            onToggleLock: (id) {
              setState(() => lockedIds.contains(id) ? lockedIds.remove(id) : lockedIds.add(id));
              _savePrefs();
            },
            onHide: (id) {
              setState(() => hiddenIds.add(id));
              _savePrefs();
            },
          ),
        ),
      ),
    );
  }

  Widget _appleCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required String badgeText,
    required List<Color> focusColors,
    required VoidCallback onTap,
    bool autofocus = false,
  }) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        child: TvFocusable(
          autofocus: autofocus,
          borderRadius: BorderRadius.circular(24),
          onTap: onTap,
          builder: (isFocused) => Container(
            height: 185,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(21),
              gradient: isFocused
                  ? LinearGradient(colors: focusColors, begin: Alignment.topCenter, end: Alignment.bottomCenter)
                  : const LinearGradient(
                      colors: [Color(0xFF4A5060), Color(0xFF2B303C)],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
              border: Border.all(
                color: isFocused ? Colors.white : Colors.white.withValues(alpha: 0.18),
                width: isFocused ? 2.5 : 1.0,
              ),
              boxShadow: isFocused
                  ? [BoxShadow(color: focusColors.first.withValues(alpha: 0.70), blurRadius: 18, spreadRadius: 1)]
                  : null,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: isFocused ? Colors.white.withValues(alpha: 0.24) : Colors.white.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(icon, size: 26, color: Colors.white),
                ),
                const SizedBox(height: 12),
                Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 12, color: isFocused ? Colors.white.withValues(alpha: 0.95) : Colors.white70),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: isFocused ? Colors.white : Colors.black.withValues(alpha: 0.28),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    badgeText,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: isFocused ? focusColors.last : Colors.white70,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _bottomToolPill(IconData icon, String label, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 3),
      child: TvFocusable(
        borderRadius: BorderRadius.circular(22),
        onTap: onTap,
        builder: (isFocused) => Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: isFocused ? const Color(0xFF22A7F0) : const Color(0xFF171924).withValues(alpha: 0.85),
            borderRadius: BorderRadius.circular(19),
            border: Border.all(
              color: isFocused ? Colors.white : Colors.white.withValues(alpha: 0.10),
              width: isFocused ? 2.0 : 1.0,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 15, color: isFocused ? Colors.white : Colors.white70),
              if (label.isNotEmpty) ...[
                const SizedBox(width: 6),
                Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.white)),
              ],
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final favItems = [...liveList, ...filmsList, ...seriesList, ...radioList]
        .where((e) => favorites.contains(e.id) && !hiddenIds.contains(e.id))
        .toList();
    final timeStr = _formatTime(_now);
    final dateStr = _formatDate(_now);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        final now = DateTime.now();
        if (_lastBackPress == null || now.difference(_lastBackPress!) > const Duration(seconds: 2)) {
          _lastBackPress = now;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(t('press_back_again'), textAlign: TextAlign.center),
              duration: const Duration(seconds: 2),
              behavior: SnackBarBehavior.floating,
            ),
          );
        } else {
          SystemNavigator.pop();
        }
      },
      child: Directionality(
        textDirection: lang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
        child: Scaffold(
          body: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: kWallpapers[wallpaperIndex].colors,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Container(
              color: Colors.black.withValues(alpha: bgDim),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                  child: Column(
                    children: [
                      // الشريط العلوي مع الساعة الصغيرة الأنيقة
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.32),
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(color: Colors.white.withValues(alpha: 0.14)),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.access_time_rounded, size: 16, color: Color(0xFF42C2F5)),
                                const SizedBox(width: 7),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(timeStr,
                                        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white)),
                                    Text(dateStr, style: const TextStyle(fontSize: 9, color: Colors.white70)),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.32),
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(streamFormat.toUpperCase(),
                                    style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Color(0xFF42C2F5))),
                                const Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 6),
                                  child: Text('•', style: TextStyle(color: Colors.white38)),
                                ),
                                const Text('Speed iptv OS', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600)),
                                const SizedBox(width: 6),
                                const CircleAvatar(radius: 3, backgroundColor: Color(0xFF42C2F5)),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text('Speed iptv',
                              style: TextStyle(fontSize: 34, fontWeight: FontWeight.w900, color: Colors.white)),
                          const SizedBox(width: 12),
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(colors: [Color(0xFF42C2F5), Color(0xFF1E88E5)]),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: const Icon(Icons.bolt_rounded, color: Colors.white, size: 28),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      TvFocusable(
                        borderRadius: BorderRadius.circular(20),
                        onTap: _openAddServerDialog,
                        builder: (isFocused) => Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                          decoration: BoxDecoration(
                            color: isFocused ? const Color(0xFF22A7F0) : Colors.black.withValues(alpha: 0.30),
                            borderRadius: BorderRadius.circular(17),
                            border: Border.all(
                              color: isFocused ? Colors.white : Colors.white.withValues(alpha: 0.14),
                              width: isFocused ? 2.0 : 1.0,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.keyboard_arrow_down, size: 16, color: Colors.white70),
                              const SizedBox(width: 4),
                              Text(
                                '${t('playlist')}: ${playlistName.isEmpty ? t('no_server') : playlistName}',
                                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                              ),
                              const SizedBox(width: 6),
                              const Icon(Icons.playlist_play, size: 16, color: Colors.white70),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 7),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.32),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.white.withValues(alpha: 0.10)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              isConnected ? Icons.check : Icons.close,
                              size: 14,
                              color: isConnected ? Colors.greenAccent : Colors.orangeAccent,
                            ),
                            const SizedBox(width: 5),
                            Text(isConnected ? t('active') : t('inactive'),
                                style: const TextStyle(fontSize: 11, color: Colors.white)),
                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10),
                              child: Text('|', style: TextStyle(color: Colors.white24)),
                            ),
                            const Icon(Icons.schedule, size: 13, color: Colors.white70),
                            const SizedBox(width: 5),
                            Text(
                              expDate.isEmpty ? '—' : expDate,
                              style: const TextStyle(fontSize: 11, color: Colors.white),
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10),
                              child: Text('|', style: TextStyle(color: Colors.white24)),
                            ),
                            const Icon(Icons.devices, size: 13, color: Colors.white70),
                            const SizedBox(width: 5),
                            Text(
                              t('screens_fmt')
                                  .replaceAll('{active}', '$activeCons')
                                  .replaceAll('{max}', '$maxCons'),
                              style: const TextStyle(fontSize: 11, color: Colors.white70),
                            ),
                          ],
                        ),
                      ),
                      if (isLoading)
                        const Padding(
                          padding: EdgeInsets.only(top: 10),
                          child: LinearProgressIndicator(minHeight: 2, color: Color(0xFF42C2F5)),
                        ),
                      const Spacer(),
                      Row(
                        children: [
                          _appleCard(
                            title: t('live'),
                            subtitle: '${liveList.length} ${t('channels')}',
                            icon: Icons.live_tv_rounded,
                            badgeText: timeStr,
                            autofocus: true,
                            focusColors: const [Color(0xFF42C2F5), Color(0xFF1A8FE3)],
                            onTap: () => _openCategoryScreen(t('live'), liveCats, liveList, isLivePreview: true),
                          ),
                          _appleCard(
                            title: t('films'),
                            subtitle: '${filmsList.length} ${t('films_c')}',
                            icon: Icons.movie_creation_outlined,
                            badgeText: timeStr,
                            focusColors: const [Color(0xFFFF7A45), Color(0xFFD9381E)],
                            onTap: () => _openCategoryScreen(t('films'), vodCats, filmsList, isPoster: true),
                          ),
                          _appleCard(
                            title: t('series'),
                            subtitle: '${seriesList.length} ${t('series_c')}',
                            icon: Icons.video_library_outlined,
                            badgeText: timeStr,
                            focusColors: const [Color(0xFFB06AB3), Color(0xFF6A1B9A)],
                            onTap: () => _openCategoryScreen(t('series'), seriesCats, seriesList, isPoster: true),
                          ),
                          _appleCard(
                            title: t('radio'),
                            subtitle: '${radioList.length} ${t('stations')}',
                            icon: Icons.sensors_rounded,
                            badgeText: timeStr,
                            focusColors: const [Color(0xFF2ECC71), Color(0xFF138D75)],
                            onTap: () => _openCategoryScreen(t('radio'), [], radioList),
                          ),
                          _appleCard(
                            title: t('favorites'),
                            subtitle: '${favItems.length} ${t('items')}',
                            icon: Icons.star_rounded,
                            badgeText: '★ ${t('saved')}',
                            focusColors: const [Color(0xFFFFCA28), Color(0xFFE65100)],
                            onTap: () => _openCategoryScreen(t('favorites'), [], favItems),
                          ),
                        ],
                      ),
                      const Spacer(),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _bottomToolPill(Icons.refresh, t('refresh'), () {
                              if (serverUrl.isNotEmpty && username.isNotEmpty) {
                                _connectXtream();
                              } else if (m3uUrl.isNotEmpty) {
                                _connectM3u();
                              } else {
                                _showMessage(t('server_required'), backgroundColor: Colors.orangeAccent);
                              }
                            }),
                            _bottomToolPill(Icons.person_outline, t('servers'), _openAddServerDialog),
                            _bottomToolPill(Icons.search, t('search'), _openSearchDialog),
                            _bottomToolPill(Icons.language, t('lang_btn'), _cycleLanguage),
                            _bottomToolPill(Icons.palette_outlined, t('wallpapers'), _openWallpapersDialog),
                            _bottomToolPill(Icons.settings_outlined, t('settings'), _openSettingsScreen),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(t('footer'),
                          textAlign: TextAlign.center, style: const TextStyle(fontSize: 10, color: Colors.white54)),
                    ],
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

// ======================= شاشة البث المباشر بـ 3 أعمدة (باقات + قنوات + معاينة مباشرة) =======================
class LiveTvSplitScreen extends StatefulWidget {
  final String title;
  final List<IptvCategory> categories;
  final List<IptvItem> items;
  final Set<String> favorites;
  final Set<String> lockedIds;
  final String pinCode;
  final String Function(String) t;
  final double brightness;
  final double contrast;
  final double saturation;
  final List<Color> wallpaperColors;
  final Function(String) onToggleFavorite;
  final Function(String) onToggleLock;
  final Function(String) onHide;
  final VoidCallback onOpenSettings;

  const LiveTvSplitScreen({
    super.key,
    required this.title,
    required this.categories,
    required this.items,
    required this.favorites,
    required this.lockedIds,
    required this.pinCode,
    required this.t,
    required this.brightness,
    required this.contrast,
    required this.saturation,
    required this.wallpaperColors,
    required this.onToggleFavorite,
    required this.onToggleLock,
    required this.onHide,
    required this.onOpenSettings,
  });

  @override
  State<LiveTvSplitScreen> createState() => _LiveTvSplitScreenState();
}

class _LiveTvSplitScreenState extends State<LiveTvSplitScreen> {
  String selectedCatId = 'ALL';
  String catSearch = '';
  String chSearch = '';
  IptvItem? activeItem;
  late final Player previewPlayer;
  late final VideoController previewController;
  bool isBuffering = false;
  String? streamError;
  final Set<String> _hiddenLocal = {};
  StreamSubscription<bool>? _bufSub;
  StreamSubscription<String>? _errSub;

  @override
  void initState() {
    super.initState();
    previewPlayer = Player(
      configuration: const PlayerConfiguration(bufferSize: 10 * 1024 * 1024),
    );
    previewController = VideoController(
      previewPlayer,
      configuration: const VideoControllerConfiguration(enableHardwareAcceleration: true),
    );
    _bufSub = previewPlayer.stream.buffering.listen((b) {
      if (mounted) setState(() => isBuffering = b);
    });
    _errSub = previewPlayer.stream.error.listen((err) {
      if (mounted && err.isNotEmpty) {
        setState(() => streamError = err);
      }
    });
    if (widget.items.isNotEmpty) {
      _previewItem(widget.items.first, force: true);
    }
  }

  Future<bool> _verifyPin() async {
    final entered = await showTvPinPadDialog(
      context,
      title: widget.t('enter_pin'),
      cancelLabel: widget.t('cancel'),
    );
    if (entered == null) return false;
    if (entered == widget.pinCode) return true;
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(widget.t('wrong_pin')), backgroundColor: Colors.redAccent),
      );
    }
    return false;
  }

  void _previewItem(IptvItem item, {bool force = false}) {
    if (!force && activeItem?.id == item.id) return;
    setState(() {
      activeItem = item;
      streamError = null;
    });
    if (item.url.isNotEmpty && !widget.lockedIds.contains(item.id)) {
      previewPlayer.open(Media(item.url));
    } else {
      previewPlayer.stop();
    }
  }

  Future<void> _openFullScreen(List<IptvItem> playlist, int index) async {
    if (playlist.isEmpty || index < 0 || index >= playlist.length) return;
    final item = playlist[index];
    if (widget.lockedIds.contains(item.id)) {
      final ok = await _verifyPin();
      if (!ok) return;
    }
    // Stop preview to avoid holding two simultaneous IPTV connections.
    await previewPlayer.stop();
    if (!mounted) return;
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PlayerScreen(
          playlist: playlist,
          initialIndex: index,
          brightness: widget.brightness,
          contrast: widget.contrast,
          saturation: widget.saturation,
          t: widget.t,
        ),
      ),
    );
    if (mounted &&
        activeItem != null &&
        activeItem!.url.isNotEmpty &&
        !widget.lockedIds.contains(activeItem!.id) &&
        !_hiddenLocal.contains(activeItem!.id)) {
      setState(() => streamError = null);
      previewPlayer.open(Media(activeItem!.url));
    }
  }

  @override
  void dispose() {
    _bufSub?.cancel();
    _errSub?.cancel();
    previewPlayer.dispose();
    super.dispose();
  }

  Widget _miniSearchBar(String hint, ValueChanged<String> onChanged) {
    return Container(
      margin: const EdgeInsets.all(6),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      height: 36,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white12),
      ),
      child: TextField(
        style: const TextStyle(fontSize: 12),
        decoration: InputDecoration(
          icon: const Icon(Icons.search, size: 16, color: Colors.white60),
          hintText: hint,
          hintStyle: const TextStyle(fontSize: 11, color: Colors.white54),
          border: InputBorder.none,
          isDense: true,
        ),
        onChanged: onChanged,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final visibleItems = widget.items.where((e) => !_hiddenLocal.contains(e.id)).toList();

    final filteredCats = widget.categories
        .where((c) => c.name.toLowerCase().contains(catSearch.toLowerCase()))
        .toList();

    final baseItems = selectedCatId == 'ALL'
        ? visibleItems
        : visibleItems.where((e) => e.categoryId == selectedCatId).toList();

    final filteredItems = chSearch.isEmpty
        ? baseItems
        : baseItems.where((e) => e.name.toLowerCase().contains(chSearch.toLowerCase())).toList();

    void launchActiveFullscreen() {
      final current = activeItem;
      if (current == null) return;
      final idx = filteredItems.indexWhere((e) => e.id == current.id);
      if (idx >= 0) {
        _openFullScreen(filteredItems, idx);
      } else {
        final fallbackIdx = visibleItems.indexWhere((e) => e.id == current.id);
        if (fallbackIdx >= 0) {
          _openFullScreen(visibleItems, fallbackIdx);
        } else {
          _openFullScreen([current], 0);
        }
      }
    }

    final isActiveLocked = activeItem != null && widget.lockedIds.contains(activeItem!.id);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: widget.wallpaperColors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Container(
          color: Colors.black.withValues(alpha: 0.55),
          child: SafeArea(
            child: Column(
              children: [
                // شريط علوي أنيق
                Container(
                  height: 52,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  color: Colors.black.withValues(alpha: 0.35),
                  child: Row(
                    children: [
                      TvFocusable(
                        borderRadius: BorderRadius.circular(10),
                        onTap: () => Navigator.pop(context),
                        builder: (isF) => Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: isF ? const Color(0xFF22A7F0) : Colors.white12,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(Icons.home_rounded, size: 20),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text('${widget.title} (${filteredItems.length})',
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      const Spacer(),
                      TvFocusable(
                        borderRadius: BorderRadius.circular(10),
                        onTap: widget.onOpenSettings,
                        builder: (isF) => Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: isF ? const Color(0xFF22A7F0) : Colors.white12,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(Icons.settings_rounded, size: 20),
                        ),
                      ),
                    ],
                  ),
                ),
                // الأعمدة الثلاثة
                Expanded(
                  child: Row(
                    children: [
                      // 1. عمود الباقات
                      Container(
                        width: 215,
                        color: Colors.black.withValues(alpha: 0.38),
                        child: Column(
                          children: [
                            _miniSearchBar(widget.t('search_cat'), (v) => setState(() => catSearch = v)),
                            Expanded(
                              child: ListView(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                children: [
                                  _catBtn('ALL', widget.t('all_cat'), visibleItems.length, auto: true),
                                  ...filteredCats.map((c) {
                                    final cnt = visibleItems.where((e) => e.categoryId == c.id).length;
                                    return _catBtn(c.id, c.name, cnt);
                                  }),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(width: 1, color: Colors.white12),
                      // 2. عمود القنوات المرقمة
                      Expanded(
                        flex: 4,
                        child: Container(
                          color: Colors.black.withValues(alpha: 0.22),
                          child: Column(
                            children: [
                              _miniSearchBar(widget.t('search_ch'), (v) => setState(() => chSearch = v)),
                              Expanded(
                                child: filteredItems.isEmpty
                                    ? Center(child: Text(widget.t('empty')))
                                    : ListView.builder(
                                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                        itemCount: filteredItems.length,
                                        itemBuilder: (_, i) {
                                          final item = filteredItems[i];
                                          final isSel = activeItem?.id == item.id;
                                          final isFav = widget.favorites.contains(item.id);
                                          final isLocked = widget.lockedIds.contains(item.id);
                                          return Padding(
                                            padding: const EdgeInsets.symmetric(vertical: 2),
                                            child: TvFocusable(
                                              borderRadius: BorderRadius.circular(10),
                                              onTap: () {
                                                if (isSel) {
                                                  _openFullScreen(filteredItems, i);
                                                } else {
                                                  _previewItem(item);
                                                }
                                              },
                                              builder: (isF) => Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                                                decoration: BoxDecoration(
                                                  color: isF
                                                      ? const Color(0xFF22A7F0)
                                                      : (isSel ? const Color(0xFF22A7F0).withValues(alpha: 0.32) : Colors.transparent),
                                                  borderRadius: BorderRadius.circular(10),
                                                  border: Border.all(
                                                    color: isF ? Colors.white : Colors.transparent,
                                                    width: isF ? 1.8 : 1.0,
                                                  ),
                                                ),
                                                child: Row(
                                                  children: [
                                                    SizedBox(
                                                      width: 30,
                                                      child: Text('${i + 1}',
                                                          style: const TextStyle(fontSize: 11, color: Colors.white60)),
                                                    ),
                                                    item.logo.isNotEmpty
                                                        ? Image.network(item.logo,
                                                            width: 28,
                                                            height: 28,
                                                            errorBuilder: (_, __, ___) => const Icon(Icons.tv, size: 22))
                                                        : const Icon(Icons.tv, size: 22),
                                                    const SizedBox(width: 8),
                                                    Expanded(
                                                      child: Text(item.name,
                                                          maxLines: 1,
                                                          overflow: TextOverflow.ellipsis,
                                                          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                                                    ),
                                                    if (isLocked)
                                                      const Padding(
                                                        padding: EdgeInsets.symmetric(horizontal: 4),
                                                        child: Icon(Icons.lock, size: 15, color: Colors.redAccent),
                                                      ),
                                                    GestureDetector(
                                                      onTap: () {
                                                        widget.onToggleFavorite(item.id);
                                                        setState(() {});
                                                      },
                                                      child: Icon(
                                                        isFav ? Icons.favorite : Icons.favorite_border,
                                                        size: 16,
                                                        color: isFav ? Colors.redAccent : Colors.white54,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Container(width: 1, color: Colors.white12),
                      // 3. عمود المعاينة المباشرة
                      Expanded(
                        flex: 5,
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AspectRatio(
                                aspectRatio: 16 / 9,
                                child: TvFocusable(
                                  borderRadius: BorderRadius.circular(14),
                                  onTap: launchActiveFullscreen,
                                  builder: (isF) => Container(
                                    decoration: BoxDecoration(
                                      color: Colors.black,
                                      borderRadius: BorderRadius.circular(14),
                                      border: Border.all(
                                        color: isF ? const Color(0xFF42C2F5) : Colors.white24,
                                        width: isF ? 3 : 1,
                                      ),
                                    ),
                                    clipBehavior: Clip.antiAlias,
                                    child: Stack(
                                      children: [
                                        Video(controller: previewController, controls: NoVideoControls),
                                        if (isActiveLocked)
                                          Container(
                                            color: Colors.black87,
                                            alignment: Alignment.center,
                                            child: const Icon(Icons.lock_rounded, color: Colors.redAccent, size: 48),
                                          )
                                        else if (streamError != null)
                                          Container(
                                            color: Colors.black87,
                                            alignment: Alignment.center,
                                            padding: const EdgeInsets.all(12),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                const Icon(Icons.error_outline, color: Colors.redAccent, size: 32),
                                                const SizedBox(height: 6),
                                                Text(
                                                  widget.t('play_error'),
                                                  textAlign: TextAlign.center,
                                                  style: const TextStyle(fontSize: 12, color: Colors.white70),
                                                ),
                                                const SizedBox(height: 8),
                                                TextButton.icon(
                                                  onPressed: () {
                                                    if (activeItem != null) {
                                                      _previewItem(activeItem!, force: true);
                                                    }
                                                  },
                                                  icon: const Icon(Icons.refresh, size: 16),
                                                  label: Text(widget.t('retry')),
                                                ),
                                              ],
                                            ),
                                          )
                                        else if (isBuffering)
                                          const Center(child: CircularProgressIndicator(color: Color(0xFF42C2F5))),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                                decoration: BoxDecoration(
                                  color: Colors.redAccent,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: const Text('LIVE TV',
                                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white)),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                activeItem?.name ?? '',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 4),
                              Text(widget.t('no_epg'),
                                  style: const TextStyle(fontSize: 12, color: Colors.white60)),
                              const Spacer(),
                              if (activeItem != null)
                                Wrap(
                                  spacing: 10,
                                  runSpacing: 8,
                                  children: [
                                    TvFocusable(
                                      borderRadius: BorderRadius.circular(12),
                                      onTap: launchActiveFullscreen,
                                      builder: (isF) => Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                                        decoration: BoxDecoration(
                                          color: isF ? const Color(0xFF42C2F5) : const Color(0xFF22A7F0),
                                          borderRadius: BorderRadius.circular(12),
                                          border: Border.all(color: isF ? Colors.white : Colors.transparent, width: 2),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            const Icon(Icons.fullscreen_rounded, size: 20),
                                            const SizedBox(width: 6),
                                            Text(widget.t('fullscreen'),
                                                style: const TextStyle(fontWeight: FontWeight.bold)),
                                          ],
                                        ),
                                      ),
                                    ),
                                    TvFocusable(
                                      borderRadius: BorderRadius.circular(12),
                                      onTap: () async {
                                        final current = activeItem;
                                        if (current == null) return;
                                        final ok = await _verifyPin();
                                        if (!ok || !mounted) return;
                                        widget.onToggleLock(current.id);
                                        setState(() {});
                                        _previewItem(current, force: true);
                                      },
                                      builder: (isF) => Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                                        decoration: BoxDecoration(
                                          color: isF ? Colors.white24 : Colors.white10,
                                          borderRadius: BorderRadius.circular(12),
                                          border: Border.all(color: isF ? Colors.white : Colors.transparent, width: 2),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(
                                              isActiveLocked ? Icons.lock : Icons.lock_open,
                                              size: 18,
                                              color: isActiveLocked ? Colors.redAccent : Colors.white,
                                            ),
                                            const SizedBox(width: 6),
                                            Text(widget.t(isActiveLocked ? 'unlock' : 'lock')),
                                          ],
                                        ),
                                      ),
                                    ),
                                    TvFocusable(
                                      borderRadius: BorderRadius.circular(12),
                                      onTap: () {
                                        final current = activeItem;
                                        if (current == null) return;
                                        widget.onHide(current.id);
                                        setState(() {
                                          _hiddenLocal.add(current.id);
                                          activeItem = null;
                                          streamError = null;
                                        });
                                        previewPlayer.stop();
                                      },
                                      builder: (isF) => Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                                        decoration: BoxDecoration(
                                          color: isF ? Colors.white24 : Colors.white10,
                                          borderRadius: BorderRadius.circular(12),
                                          border: Border.all(color: isF ? Colors.white : Colors.transparent, width: 2),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            const Icon(Icons.visibility_off, size: 18, color: Colors.white70),
                                            const SizedBox(width: 6),
                                            Text(widget.t('hide')),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _catBtn(String id, String name, int count, {bool auto = false}) {
    final isSel = selectedCatId == id;
    return TvFocusable(
      autofocus: auto,
      borderRadius: BorderRadius.circular(8),
      onTap: () => setState(() => selectedCatId = id),
      builder: (isF) => Container(
        margin: const EdgeInsets.symmetric(vertical: 2),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: isF
              ? const Color(0xFF22A7F0)
              : (isSel ? const Color(0xFF22A7F0).withValues(alpha: 0.32) : Colors.transparent),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: isF ? Colors.white : Colors.transparent, width: 1.5),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 12, fontWeight: (isF || isSel) ? FontWeight.bold : FontWeight.normal)),
            ),
            Text('$count', style: const TextStyle(fontSize: 10, color: Colors.white60)),
          ],
        ),
      ),
    );
  }
}

// ======================= شاشة الإعدادات بشكل مربعات أنيقة بستايل Speed iptv =======================
class SettingsGridScreen extends StatefulWidget {
  final String lang;
  final List<Color> wallpaperColors;
  final String streamFormat;
  final bool use24Hour;
  final double brightness;
  final double contrast;
  final double saturation;
  final String pinCode;
  final List<IptvItem> allItems;
  final Set<String> lockedIds;
  final Set<String> hiddenIds;
  final String Function(String) t;
  final Function(String) onStreamFormatChanged;
  final Function(bool) onTimeFormatChanged;
  final VoidCallback onCycleLanguage;
  final Function(double, double, double) onDisplayChanged;
  final Function(String) onChangePin;
  final Function(String) onUnlockItem;
  final Function(String) onUnhideItem;
  final VoidCallback onResetAll;

  const SettingsGridScreen({
    super.key,
    required this.lang,
    required this.wallpaperColors,
    required this.streamFormat,
    required this.use24Hour,
    required this.brightness,
    required this.contrast,
    required this.saturation,
    required this.pinCode,
    required this.allItems,
    required this.lockedIds,
    required this.hiddenIds,
    required this.t,
    required this.onStreamFormatChanged,
    required this.onTimeFormatChanged,
    required this.onCycleLanguage,
    required this.onDisplayChanged,
    required this.onChangePin,
    required this.onUnlockItem,
    required this.onUnhideItem,
    required this.onResetAll,
  });

  @override
  State<SettingsGridScreen> createState() => _SettingsGridScreenState();
}

class _SettingsGridScreenState extends State<SettingsGridScreen> {
  late String _fmt;
  late bool _is24;
  late double _b;
  late double _c;
  late double _s;
  late String _pin;
  late Set<String> _locked;
  late Set<String> _hidden;
  bool _testingSpeed = false;
  String? _lastSpeed;

  @override
  void initState() {
    super.initState();
    _fmt = widget.streamFormat;
    _is24 = widget.use24Hour;
    _b = widget.brightness;
    _c = widget.contrast;
    _s = widget.saturation;
    _pin = widget.pinCode;
    _locked = Set<String>.from(widget.lockedIds);
    _hidden = Set<String>.from(widget.hiddenIds);
  }

  Future<bool> _verifyPin() async {
    final entered = await showTvPinPadDialog(
      context,
      title: widget.t('enter_pin'),
      cancelLabel: widget.t('cancel'),
    );
    if (entered == null) return false;
    if (entered == _pin) return true;
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(widget.t('wrong_pin')), backgroundColor: Colors.redAccent),
      );
    }
    return false;
  }

  void _showManageIdsDialog({required bool isLockedList}) {
    showDialog(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (ctx, setD) {
          final targetIds = isLockedList ? _locked : _hidden;
          final itemsById = {for (final i in widget.allItems) i.id: i};
          final idsList = targetIds.toList();

          return AlertDialog(
            backgroundColor: const Color(0xFF1F2336),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
            title: Text(widget.t(isLockedList ? 'locked_list' : 'hidden_list')),
            content: SizedBox(
              width: 380,
              height: 280,
              child: idsList.isEmpty
                  ? Center(child: Text(widget.t('no_items'), style: const TextStyle(color: Colors.white60)))
                  : ListView.builder(
                      itemCount: idsList.length,
                      itemBuilder: (_, i) {
                        final id = idsList[i];
                        final name = itemsById[id]?.name ?? id;
                        return ListTile(
                          leading: Icon(
                            isLockedList ? Icons.lock : Icons.visibility_off,
                            color: isLockedList ? Colors.redAccent : Colors.white54,
                          ),
                          title: Text(name, maxLines: 1, overflow: TextOverflow.ellipsis),
                          trailing: TextButton(
                            onPressed: () {
                              if (isLockedList) {
                                widget.onUnlockItem(id);
                                setState(() => _locked.remove(id));
                              } else {
                                widget.onUnhideItem(id);
                                setState(() => _hidden.remove(id));
                              }
                              setD(() {});
                            },
                            child: Text(widget.t(isLockedList ? 'unlock' : 'restore')),
                          ),
                        );
                      },
                    ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: Text(widget.t('close'), style: const TextStyle(color: Color(0xFF42C2F5))),
              ),
            ],
          );
        },
      ),
    );
  }

  void _showStreamFormatDialog() {
    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (c, setD) => AlertDialog(
          backgroundColor: const Color(0xFF1F2336),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
          title: Text(widget.t('stream_format')),
          content: RadioGroup<String>(
            groupValue: _fmt,
            onChanged: (v) {
              if (v == null) return;
              setState(() => _fmt = v);
              setD(() {});
              widget.onStreamFormatChanged(_fmt);
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: const [
                RadioListTile<String>(
                  activeColor: Color(0xFF42C2F5),
                  title: Text('HLS (.m3u8)'),
                  value: 'm3u8',
                ),
                RadioListTile<String>(
                  activeColor: Color(0xFF42C2F5),
                  title: Text('MPEG-TS (.ts)'),
                  value: 'ts',
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(widget.t('close'), style: const TextStyle(color: Color(0xFF42C2F5))),
            ),
          ],
        ),
      ),
    );
  }

  void _showTimeFormatDialog() {
    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (c, setD) => AlertDialog(
          backgroundColor: const Color(0xFF1F2336),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
          title: Text(widget.t('time_format')),
          content: RadioGroup<bool>(
            groupValue: _is24,
            onChanged: (v) {
              if (v == null) return;
              setState(() => _is24 = v);
              setD(() {});
              widget.onTimeFormatChanged(_is24);
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                RadioListTile<bool>(
                  activeColor: const Color(0xFF42C2F5),
                  title: Text(widget.t('format_12')),
                  value: false,
                ),
                RadioListTile<bool>(
                  activeColor: const Color(0xFF42C2F5),
                  title: Text(widget.t('format_24')),
                  value: true,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(widget.t('close'), style: const TextStyle(color: Color(0xFF42C2F5))),
            ),
          ],
        ),
      ),
    );
  }

  void _showDisplayDialog() {
    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (c, setD) => AlertDialog(
          backgroundColor: const Color(0xFF1F2336),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
          title: Text(widget.t('display')),
          content: SizedBox(
            width: 360,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('${widget.t('brightness')}: ${(_b * 100).round()}%'),
                Slider(
                  value: _b,
                  min: 0.5,
                  max: 1.5,
                  onChanged: (v) {
                    setD(() => _b = v);
                    setState(() {});
                    widget.onDisplayChanged(_b, _c, _s);
                  },
                ),
                Text('${widget.t('contrast')}: ${(_c * 100).round()}%'),
                Slider(
                  value: _c,
                  min: 0.5,
                  max: 1.5,
                  onChanged: (v) {
                    setD(() => _c = v);
                    setState(() {});
                    widget.onDisplayChanged(_b, _c, _s);
                  },
                ),
                Text('${widget.t('saturation')}: ${(_s * 100).round()}%'),
                Slider(
                  value: _s,
                  min: 0.0,
                  max: 2.0,
                  onChanged: (v) {
                    setD(() => _s = v);
                    setState(() {});
                    widget.onDisplayChanged(_b, _c, _s);
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('OK')),
          ],
        ),
      ),
    );
  }

  Future<void> _runSpeedTest() async {
    if (_testingSpeed) return;
    setState(() => _testingSpeed = true);
    try {
      final sw = Stopwatch()..start();
      final res = await http
          .get(Uri.parse('https://speed.cloudflare.com/__down?bytes=2500000'))
          .timeout(const Duration(seconds: 15));
      sw.stop();
      if (res.statusCode != 200) throw Exception('HTTP ${res.statusCode}');
      final secs = sw.elapsedMilliseconds / 1000.0;
      final mbps = ((res.bodyBytes.length * 8) / 1000000.0) / (secs > 0 ? secs : 0.1);
      final label = '${mbps.toStringAsFixed(1)} Mbps';
      if (!mounted) return;
      setState(() {
        _lastSpeed = label;
        _testingSpeed = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(label), backgroundColor: Colors.green),
      );
    } catch (_) {
      if (!mounted) return;
      setState(() => _testingSpeed = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(widget.t('speed_error')), backgroundColor: Colors.redAccent),
      );
    }
  }

  Widget _tile(IconData icon, String title, String subtitle, VoidCallback onTap, {bool auto = false}) {
    return TvFocusable(
      autofocus: auto,
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      builder: (isF) => Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: isF
              ? const LinearGradient(colors: [Color(0xFF42C2F5), Color(0xFF1A8FE3)])
              : LinearGradient(
                  colors: [
                    Colors.white.withValues(alpha: 0.14),
                    Colors.white.withValues(alpha: 0.06),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
          border: Border.all(color: isF ? Colors.white : Colors.white24, width: isF ? 2.5 : 1),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 38, color: Colors.white),
            const SizedBox(height: 12),
            Text(
              title,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 4),
            Text(subtitle, style: const TextStyle(fontSize: 11, color: Colors.white70)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: widget.wallpaperColors, begin: Alignment.topLeft, end: Alignment.bottomRight),
        ),
        child: Container(
          color: Colors.black.withValues(alpha: 0.45),
          child: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back_rounded, size: 28),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const SizedBox(width: 8),
                      Text(widget.t('settings'), style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
                Expanded(
                  child: GridView.count(
                    crossAxisCount: 4,
                    padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 1.25,
                    children: [
                      _tile(Icons.family_restroom_rounded, widget.t('parental'), 'PIN', () async {
                        final ok = await _verifyPin();
                        if (!ok || !context.mounted) return;
                        final np = await showTvPinPadDialog(
                          context,
                          title: widget.t('new_pin'),
                          cancelLabel: widget.t('cancel'),
                        );
                        if (np != null && np.length == 4) {
                          if (!mounted) return;
                          setState(() => _pin = np);
                          widget.onChangePin(np);
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(widget.t('pin_changed')), backgroundColor: Colors.green),
                            );
                          }
                        }
                      }, auto: true),
                      _tile(Icons.live_tv_rounded, widget.t('stream_format'), _fmt.toUpperCase(), _showStreamFormatDialog),
                      _tile(Icons.access_time_rounded, widget.t('time_format'), _is24 ? '24H' : '12H', _showTimeFormatDialog),
                      _tile(Icons.translate_rounded, widget.t('lang_btn'), widget.lang.toUpperCase(), () {
                        widget.onCycleLanguage();
                        Navigator.pop(context);
                      }),
                      _tile(Icons.tune_rounded, widget.t('display'), '${(_b * 100).round()}%', _showDisplayDialog),
                      _tile(
                        Icons.speed_rounded,
                        widget.t('speed_test'),
                        _testingSpeed ? widget.t('testing') : (_lastSpeed ?? 'Cloudflare'),
                        _runSpeedTest,
                      ),
                      _tile(Icons.lock_rounded, widget.t('locked_list'), '${_locked.length}', () async {
                        final ok = await _verifyPin();
                        if (!ok || !mounted) return;
                        _showManageIdsDialog(isLockedList: true);
                      }),
                      _tile(Icons.visibility_off_rounded, widget.t('hidden_list'), '${_hidden.length}', () {
                        _showManageIdsDialog(isLockedList: false);
                      }),
                      _tile(Icons.lock_open_rounded, widget.t('reset_all'),
                          '${_locked.length} / ${_hidden.length}', () async {
                        final ok = await _verifyPin();
                        if (!ok || !context.mounted) return;
                        setState(() {
                          _locked.clear();
                          _hidden.clear();
                        });
                        widget.onResetAll();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(widget.t('reset_done')), backgroundColor: Colors.green),
                        );
                      }),
                      _tile(Icons.info_outline_rounded, widget.t('about'), 'Speed iptv v2.0', () {
                        showDialog(
                          context: context,
                          builder: (c) => AlertDialog(
                            backgroundColor: const Color(0xFF1F2336),
                            title: const Text('Speed iptv v2.0'),
                            content: Text(widget.t('footer')),
                            actions: [
                              TextButton(onPressed: () => Navigator.pop(c), child: const Text('OK')),
                            ],
                          ),
                        );
                      }),
                    ],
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

// ======================= شاشة الباقات للأفلام والمسلسلات والراديو =======================
class CategoryScreen extends StatefulWidget {
  final String title;
  final List<IptvCategory> categories;
  final List<IptvItem> items;
  final bool isPosterGrid;
  final Set<String> favorites;
  final Set<String> lockedIds;
  final String pinCode;
  final String serverUrl;
  final String username;
  final String password;
  final String Function(String) t;
  final double brightness;
  final double contrast;
  final double saturation;
  final Function(String) onToggleFavorite;
  final Function(String) onToggleLock;
  final Function(String) onHide;

  const CategoryScreen({
    super.key,
    required this.title,
    required this.categories,
    required this.items,
    required this.isPosterGrid,
    required this.favorites,
    required this.lockedIds,
    required this.pinCode,
    required this.serverUrl,
    required this.username,
    required this.password,
    required this.t,
    required this.brightness,
    required this.contrast,
    required this.saturation,
    required this.onToggleFavorite,
    required this.onToggleLock,
    required this.onHide,
  });

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  String selectedCatId = 'ALL';
  final Set<String> _hiddenLocal = {};

  Future<bool> _verifyPin() async {
    final entered = await showTvPinPadDialog(
      context,
      title: widget.t('enter_pin'),
      cancelLabel: widget.t('cancel'),
    );
    if (entered == null) return false;
    if (entered == widget.pinCode) return true;
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(widget.t('wrong_pin')), backgroundColor: Colors.redAccent),
      );
    }
    return false;
  }

  Future<void> _openItem(IptvItem item, List<IptvItem> playlist) async {
    if (widget.lockedIds.contains(item.id)) {
      final ok = await _verifyPin();
      if (!ok) return;
    }
    if (!mounted) return;

    if (item.category == 'film') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => MovieDetailsScreen(
            item: item,
            serverUrl: widget.serverUrl,
            username: widget.username,
            password: widget.password,
            brightness: widget.brightness,
            contrast: widget.contrast,
            saturation: widget.saturation,
            isFavorite: widget.favorites.contains(item.id),
            t: widget.t,
            onToggleFavorite: () {
              widget.onToggleFavorite(item.id);
              setState(() {});
            },
          ),
        ),
      );
      return;
    }

    if (item.category == 'series') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => SeriesDetailsScreen(
            item: item,
            serverUrl: widget.serverUrl,
            username: widget.username,
            password: widget.password,
            brightness: widget.brightness,
            contrast: widget.contrast,
            saturation: widget.saturation,
            isFavorite: widget.favorites.contains(item.id),
            t: widget.t,
            onToggleFavorite: () {
              widget.onToggleFavorite(item.id);
              setState(() {});
            },
          ),
        ),
      );
      return;
    }

    final playable = filterPlayablePlaylist(playlist);
    final idx = playable.indexWhere((e) => e.id == item.id);
    if (idx < 0) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PlayerScreen(
          playlist: playable,
          initialIndex: idx,
          brightness: widget.brightness,
          contrast: widget.contrast,
          saturation: widget.saturation,
          t: widget.t,
        ),
      ),
    );
  }

  Widget _catRow(String id, String name, int count, {bool auto = false}) {
    final isSel = selectedCatId == id;
    return TvFocusable(
      autofocus: auto,
      borderRadius: BorderRadius.circular(10),
      onTap: () => setState(() => selectedCatId = id),
      builder: (isF) => Container(
        margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: isF
              ? const Color(0xFF22A7F0)
              : (isSel ? const Color(0xFF22A7F0).withValues(alpha: 0.28) : Colors.transparent),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: isF ? Colors.white : Colors.transparent, width: isF ? 2.0 : 1.0),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: (isF || isSel) ? FontWeight.bold : FontWeight.normal,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(width: 6),
            Text('$count', style: const TextStyle(color: Colors.white70, fontSize: 11)),
          ],
        ),
      ),
    );
  }

  Widget _tvActionIcon(IconData icon, Color color, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 3),
      child: TvFocusable(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        builder: (isF) => Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: isF ? const Color(0xFF22A7F0) : Colors.white.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: isF ? Colors.white : Colors.transparent, width: isF ? 2.0 : 1.0),
          ),
          child: Icon(icon, size: 20, color: isF ? Colors.white : color),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final visibleItems = widget.items.where((e) => !_hiddenLocal.contains(e.id)).toList();
    final filtered = selectedCatId == 'ALL'
        ? visibleItems
        : visibleItems.where((e) => e.categoryId == selectedCatId).toList();

    return Scaffold(
      backgroundColor: const Color(0xFF0A0D18),
      appBar: AppBar(
        title: Text('${widget.title} (${filtered.length})'),
        backgroundColor: const Color(0xFF141826),
      ),
      body: Row(
        children: [
          if (widget.categories.isNotEmpty)
            Container(
              width: 245,
              color: const Color(0xFF121520),
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 6),
                children: [
                  _catRow('ALL', widget.t('all_cat'), visibleItems.length, auto: true),
                  const Divider(height: 8, color: Colors.white12),
                  ...widget.categories.map((c) {
                    final count = visibleItems.where((e) => e.categoryId == c.id).length;
                    return _catRow(c.id, c.name, count);
                  }),
                ],
              ),
            ),
          Expanded(
            child: filtered.isEmpty
                ? Center(child: Text(widget.t('empty'), style: const TextStyle(color: Colors.white60)))
                : widget.isPosterGrid
                    ? GridView.builder(
                        padding: const EdgeInsets.all(14),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 5,
                          childAspectRatio: 0.66,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                        ),
                        itemCount: filtered.length,
                        itemBuilder: (_, i) {
                          final item = filtered[i];
                          final isFav = widget.favorites.contains(item.id);
                          final isLocked = widget.lockedIds.contains(item.id);
                          return TvFocusable(
                            borderRadius: BorderRadius.circular(14),
                            onTap: () => _openItem(item, filtered),
                            builder: (isFocused) => Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                border: isFocused
                                    ? Border.all(color: Colors.white, width: 3.0)
                                    : Border.all(color: Colors.transparent, width: 1.0),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(11),
                                child: Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    item.logo.isNotEmpty
                                        ? Image.network(item.logo,
                                            fit: BoxFit.cover,
                                            errorBuilder: (_, __, ___) => Container(
                                                color: const Color(0xFF1A1E2E),
                                                child: Icon(
                                                  item.category == 'series'
                                                      ? Icons.video_library
                                                      : Icons.movie,
                                                  size: 38,
                                                )))
                                        : Container(
                                            color: const Color(0xFF1A1E2E),
                                            child: Icon(
                                              item.category == 'series'
                                                  ? Icons.video_library
                                                  : Icons.movie,
                                              size: 38,
                                            )),
                                    Positioned(
                                      bottom: 0,
                                      left: 0,
                                      right: 0,
                                      child: Container(
                                        padding: const EdgeInsets.all(7),
                                        color: Colors.black87,
                                        child: Text(item.name,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                                      ),
                                    ),
                                    Positioned(
                                      top: 4,
                                      right: 4,
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(isFav ? Icons.star : Icons.star_border, color: Colors.amber, size: 18),
                                          if (isLocked) const Icon(Icons.lock, color: Colors.redAccent, size: 16),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                        itemCount: filtered.length,
                        itemBuilder: (_, i) {
                          final item = filtered[i];
                          final isFav = widget.favorites.contains(item.id);
                          final isLocked = widget.lockedIds.contains(item.id);
                          final fallbackIcon = switch (item.category) {
                            'film' => Icons.movie,
                            'series' => Icons.video_library,
                            'radio' => Icons.radio,
                            _ => Icons.tv,
                          };
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 3),
                            child: Row(
                              children: [
                                Expanded(
                                  child: TvFocusable(
                                    autofocus: i == 0 && widget.categories.isEmpty,
                                    borderRadius: BorderRadius.circular(12),
                                    onTap: () => _openItem(item, filtered),
                                    builder: (isF) => Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                      decoration: BoxDecoration(
                                        color: isF
                                            ? const Color(0xFF22A7F0)
                                            : Colors.white.withValues(alpha: 0.05),
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                          color: isF ? Colors.white : Colors.transparent,
                                          width: isF ? 2.0 : 1.0,
                                        ),
                                      ),
                                      child: Row(
                                        children: [
                                          item.logo.isNotEmpty
                                              ? Image.network(item.logo,
                                                  width: 36,
                                                  height: 36,
                                                  errorBuilder: (_, __, ___) => Icon(fallbackIcon, size: 28))
                                              : Icon(fallbackIcon, size: 28),
                                          const SizedBox(width: 12),
                                          Expanded(
                                            child: Text(
                                              item.name,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                fontSize: 15,
                                                fontWeight: isF ? FontWeight.bold : FontWeight.w500,
                                              ),
                                            ),
                                          ),
                                          if (isLocked)
                                            const Icon(Icons.lock, color: Colors.redAccent, size: 18),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 6),
                                _tvActionIcon(
                                  isFav ? Icons.star : Icons.star_border,
                                  Colors.amber,
                                  () {
                                    widget.onToggleFavorite(item.id);
                                    setState(() {});
                                  },
                                ),
                                _tvActionIcon(
                                  isLocked ? Icons.lock : Icons.lock_open,
                                  isLocked ? Colors.redAccent : Colors.white70,
                                  () async {
                                    final ok = await _verifyPin();
                                    if (!ok) return;
                                    widget.onToggleLock(item.id);
                                    setState(() {});
                                  },
                                ),
                                _tvActionIcon(
                                  Icons.visibility_off,
                                  Colors.white54,
                                  () {
                                    widget.onHide(item.id);
                                    setState(() => _hiddenLocal.add(item.id));
                                  },
                                ),
                              ],
                            ),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }
}

// ======================= شاشة تفاصيل ونبذة الفيلم =======================
class MovieDetailsScreen extends StatefulWidget {
  final IptvItem item;
  final String serverUrl;
  final String username;
  final String password;
  final double brightness;
  final double contrast;
  final double saturation;
  final bool isFavorite;
  final String Function(String) t;
  final VoidCallback onToggleFavorite;

  const MovieDetailsScreen({
    super.key,
    required this.item,
    required this.serverUrl,
    required this.username,
    required this.password,
    required this.brightness,
    required this.contrast,
    required this.saturation,
    required this.isFavorite,
    required this.t,
    required this.onToggleFavorite,
  });

  @override
  State<MovieDetailsScreen> createState() => _MovieDetailsScreenState();
}

class _MovieDetailsScreenState extends State<MovieDetailsScreen> {
  bool isLoading = true;
  String plot = '';
  String cast = '';
  String genre = '';
  String releaseDate = '';
  String duration = '';
  String rating = '';
  late bool fav;

  @override
  void initState() {
    super.initState();
    fav = widget.isFavorite;
    _fetchMovieInfo();
  }

  Future<void> _fetchMovieInfo() async {
    if (widget.serverUrl.isEmpty || widget.item.streamId.isEmpty) {
      if (mounted) setState(() => isLoading = false);
      return;
    }
    try {
      final uri = buildXtreamApiUri(
        widget.serverUrl,
        widget.username,
        widget.password,
        extraParams: {
          'action': 'get_vod_info',
          'vod_id': widget.item.streamId,
        },
      );
      final res = await http.get(uri).timeout(kHttpTimeout);
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        final info = data is Map && data['info'] is Map ? data['info'] as Map : const {};
        if (!mounted) return;
        setState(() {
          plot = (info['plot'] ?? info['description'] ?? '').toString();
          cast = (info['cast'] ?? '').toString();
          genre = (info['genre'] ?? '').toString();
          releaseDate = (info['releasedate'] ?? '').toString();
          duration = (info['duration'] ?? '').toString();
          rating = (info['rating'] ?? '').toString();
          isLoading = false;
        });
        return;
      }
    } catch (_) {}
    if (mounted) setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0D18),
      body: Stack(
        fit: StackFit.expand,
        children: [
          if (widget.item.logo.isNotEmpty)
            Image.network(widget.item.logo, fit: BoxFit.cover, errorBuilder: (_, __, ___) => const SizedBox()),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF0A0D18).withValues(alpha: 0.95),
                  const Color(0xFF0A0D18).withValues(alpha: 0.80),
                  const Color(0xFF0A0D18).withValues(alpha: 0.98),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white, size: 28),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(18),
                          child: SizedBox(
                            width: 190,
                            height: 280,
                            child: widget.item.logo.isNotEmpty
                                ? Image.network(widget.item.logo,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, __, ___) =>
                                        Container(color: const Color(0xFF1A1E2E), child: const Icon(Icons.movie, size: 54)))
                                : Container(color: const Color(0xFF1A1E2E), child: const Icon(Icons.movie, size: 54)),
                          ),
                        ),
                        const SizedBox(width: 28),
                        Expanded(
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(widget.item.name,
                                    style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white)),
                                const SizedBox(height: 12),
                                if (isLoading)
                                  const CircularProgressIndicator()
                                else ...[
                                  Wrap(
                                    spacing: 10,
                                    runSpacing: 8,
                                    children: [
                                      if (rating.isNotEmpty && rating != '0')
                                        Chip(
                                          backgroundColor: Colors.amber.withValues(alpha: 0.2),
                                          label: Text('⭐ $rating', style: const TextStyle(color: Colors.amber)),
                                        ),
                                      if (releaseDate.isNotEmpty) Chip(label: Text(releaseDate)),
                                      if (duration.isNotEmpty) Chip(label: Text(duration)),
                                      if (genre.isNotEmpty) Chip(label: Text(genre)),
                                    ],
                                  ),
                                  const SizedBox(height: 18),
                                  Text(
                                    plot.isNotEmpty ? plot : widget.t('no_plot'),
                                    style: const TextStyle(fontSize: 15, height: 1.6, color: Colors.white70),
                                  ),
                                  if (cast.isNotEmpty) ...[
                                    const SizedBox(height: 14),
                                    Text('${widget.t('cast')}: $cast',
                                        style: const TextStyle(fontSize: 13, color: Colors.white54)),
                                  ],
                                ],
                                const SizedBox(height: 26),
                                Row(
                                  children: [
                                    TvFocusable(
                                      autofocus: true,
                                      borderRadius: BorderRadius.circular(14),
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) => PlayerScreen(
                                              playlist: [widget.item],
                                              initialIndex: 0,
                                              brightness: widget.brightness,
                                              contrast: widget.contrast,
                                              saturation: widget.saturation,
                                              t: widget.t,
                                            ),
                                          ),
                                        );
                                      },
                                      builder: (isF) => Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                                        decoration: BoxDecoration(
                                          color: isF ? const Color(0xFF42C2F5) : const Color(0xFF22A7F0),
                                          borderRadius: BorderRadius.circular(14),
                                          border: Border.all(color: isF ? Colors.white : Colors.transparent, width: 2.5),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            const Icon(Icons.play_arrow_rounded, size: 28, color: Colors.white),
                                            const SizedBox(width: 8),
                                            Text(widget.t('watch_movie'),
                                                style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Colors.white)),
                                          ],
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 14),
                                    TvFocusable(
                                      borderRadius: BorderRadius.circular(14),
                                      onTap: () {
                                        widget.onToggleFavorite();
                                        setState(() => fav = !fav);
                                      },
                                      builder: (isF) => Container(
                                        padding: const EdgeInsets.all(12),
                                        decoration: BoxDecoration(
                                          color: isF ? Colors.white24 : Colors.white10,
                                          borderRadius: BorderRadius.circular(14),
                                          border: Border.all(color: isF ? Colors.white : Colors.transparent, width: 2),
                                        ),
                                        child: Icon(fav ? Icons.star : Icons.star_border, color: Colors.amber, size: 28),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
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

// ======================= شاشة تفاصيل وحلقات المسلسل =======================
class SeriesDetailsScreen extends StatefulWidget {
  final IptvItem item;
  final String serverUrl;
  final String username;
  final String password;
  final double brightness;
  final double contrast;
  final double saturation;
  final bool isFavorite;
  final String Function(String) t;
  final VoidCallback onToggleFavorite;

  const SeriesDetailsScreen({
    super.key,
    required this.item,
    required this.serverUrl,
    required this.username,
    required this.password,
    required this.brightness,
    required this.contrast,
    required this.saturation,
    required this.isFavorite,
    required this.t,
    required this.onToggleFavorite,
  });

  @override
  State<SeriesDetailsScreen> createState() => _SeriesDetailsScreenState();
}

class _SeriesDetailsScreenState extends State<SeriesDetailsScreen> {
  bool isLoading = true;
  String plot = '';
  String cast = '';
  String genre = '';
  String releaseDate = '';
  String rating = '';
  String selectedSeason = '';
  Map<String, List<IptvEpisode>> episodesBySeason = {};
  late bool fav;

  @override
  void initState() {
    super.initState();
    fav = widget.isFavorite;
    _fetchSeriesInfo();
  }

  Future<void> _fetchSeriesInfo() async {
    if (widget.serverUrl.isEmpty || widget.item.streamId.isEmpty) {
      if (mounted) setState(() => isLoading = false);
      return;
    }
    try {
      final uri = buildXtreamApiUri(
        widget.serverUrl,
        widget.username,
        widget.password,
        extraParams: {
          'action': 'get_series_info',
          'series_id': widget.item.streamId,
        },
      );
      final res = await http.get(uri).timeout(kHttpTimeout);
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        final info = data is Map && data['info'] is Map ? data['info'] as Map : const {};
        final rawEpisodes = data is Map ? data['episodes'] : null;
        final Map<String, List<IptvEpisode>> parsed = {};

        void parseSeasonList(String seasonKey, dynamic list) {
          if (list is! List) return;
          final eps = <IptvEpisode>[];
          for (final e in list) {
            if (e is! Map) continue;
            final id = e['id']?.toString() ?? '';
            if (id.isEmpty) continue;
            final epInfo = e['info'] is Map ? e['info'] as Map : const {};
            final numVal = int.tryParse(e['episode_num']?.toString() ?? '') ?? (eps.length + 1);
            eps.add(
              IptvEpisode(
                id: id,
                title: (e['title'] ?? '${widget.t('episode')} $numVal').toString(),
                season: seasonKey,
                episodeNum: numVal,
                containerExtension: (e['container_extension'] ?? 'mp4').toString(),
                duration: (epInfo['duration'] ?? '').toString(),
                plot: (epInfo['plot'] ?? '').toString(),
                image: (epInfo['movie_image'] ?? widget.item.logo).toString(),
              ),
            );
          }
          if (eps.isNotEmpty) {
            parsed[seasonKey] = eps;
          }
        }

        if (rawEpisodes is Map) {
          rawEpisodes.forEach((key, value) => parseSeasonList(key.toString(), value));
        } else if (rawEpisodes is List) {
          for (var i = 0; i < rawEpisodes.length; i++) {
            parseSeasonList('${i + 1}', rawEpisodes[i]);
          }
        }

        final sortedKeys = parsed.keys.toList()
          ..sort((a, b) {
            final na = int.tryParse(a);
            final nb = int.tryParse(b);
            if (na != null && nb != null) return na.compareTo(nb);
            return a.compareTo(b);
          });
        final ordered = {for (final k in sortedKeys) k: parsed[k]!};

        if (!mounted) return;
        setState(() {
          plot = (info['plot'] ?? info['description'] ?? '').toString();
          cast = (info['cast'] ?? '').toString();
          genre = (info['genre'] ?? '').toString();
          releaseDate = (info['releaseDate'] ?? info['releasedate'] ?? '').toString();
          rating = (info['rating'] ?? '').toString();
          episodesBySeason = ordered;
          selectedSeason = ordered.isNotEmpty ? ordered.keys.first : '';
          isLoading = false;
        });
        return;
      }
    } catch (_) {}
    if (mounted) setState(() => isLoading = false);
  }

  void _playEpisode(List<IptvEpisode> seasonEpisodes, int index) {
    final base = normalizeServerUrl(widget.serverUrl);
    final user = Uri.encodeComponent(widget.username);
    final pass = Uri.encodeComponent(widget.password);
    final playlist = seasonEpisodes
        .map(
          (ep) => IptvItem(
            id: 'ep_${ep.id}',
            streamId: ep.id,
            name: ep.title,
            url: '$base/series/$user/$pass/${ep.id}.${ep.containerExtension}',
            logo: ep.image.isNotEmpty ? ep.image : widget.item.logo,
            category: 'film',
            categoryId: widget.item.categoryId,
          ),
        )
        .toList();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PlayerScreen(
          playlist: playlist,
          initialIndex: index,
          brightness: widget.brightness,
          contrast: widget.contrast,
          saturation: widget.saturation,
          t: widget.t,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final seasons = episodesBySeason.keys.toList();
    final currentEpisodes = episodesBySeason[selectedSeason] ?? const [];

    return Scaffold(
      backgroundColor: const Color(0xFF0A0D18),
      body: Stack(
        fit: StackFit.expand,
        children: [
          if (widget.item.logo.isNotEmpty)
            Image.network(widget.item.logo, fit: BoxFit.cover, errorBuilder: (_, __, ___) => const SizedBox()),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF0A0D18).withValues(alpha: 0.95),
                  const Color(0xFF0A0D18).withValues(alpha: 0.84),
                  const Color(0xFF0A0D18).withValues(alpha: 0.98),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.white, size: 28),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          widget.item.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                      ),
                      TvFocusable(
                        borderRadius: BorderRadius.circular(14),
                        onTap: () {
                          widget.onToggleFavorite();
                          setState(() => fav = !fav);
                        },
                        builder: (isF) => Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: isF ? Colors.white24 : Colors.white10,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: isF ? Colors.white : Colors.transparent, width: 2),
                          ),
                          child: Icon(fav ? Icons.star : Icons.star_border, color: Colors.amber, size: 24),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: isLoading
                        ? const Center(child: CircularProgressIndicator(color: Color(0xFF42C2F5)))
                        : Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: 240,
                                child: SingleChildScrollView(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(16),
                                        child: SizedBox(
                                          width: 170,
                                          height: 240,
                                          child: widget.item.logo.isNotEmpty
                                              ? Image.network(widget.item.logo,
                                                  fit: BoxFit.cover,
                                                  errorBuilder: (_, __, ___) => Container(
                                                      color: const Color(0xFF1A1E2E),
                                                      child: const Icon(Icons.video_library, size: 48)))
                                              : Container(
                                                  color: const Color(0xFF1A1E2E),
                                                  child: const Icon(Icons.video_library, size: 48)),
                                        ),
                                      ),
                                      const SizedBox(height: 12),
                                      Wrap(
                                        spacing: 8,
                                        runSpacing: 6,
                                        children: [
                                          if (rating.isNotEmpty && rating != '0')
                                            Chip(
                                              backgroundColor: Colors.amber.withValues(alpha: 0.2),
                                              label: Text('⭐ $rating', style: const TextStyle(color: Colors.amber)),
                                            ),
                                          if (releaseDate.isNotEmpty) Chip(label: Text(releaseDate)),
                                          if (genre.isNotEmpty) Chip(label: Text(genre)),
                                        ],
                                      ),
                                      if (plot.isNotEmpty) ...[
                                        const SizedBox(height: 10),
                                        Text(plot, style: const TextStyle(fontSize: 13, height: 1.5, color: Colors.white70)),
                                      ],
                                      if (cast.isNotEmpty) ...[
                                        const SizedBox(height: 10),
                                        Text('${widget.t('cast')}: $cast',
                                            style: const TextStyle(fontSize: 12, color: Colors.white54)),
                                      ],
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(width: 24),
                              Expanded(
                                child: seasons.isEmpty
                                    ? Center(
                                        child: Text(widget.t('no_episodes'),
                                            style: const TextStyle(color: Colors.white60, fontSize: 15)),
                                      )
                                    : Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(widget.t('seasons'),
                                              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                                          const SizedBox(height: 8),
                                          SingleChildScrollView(
                                            scrollDirection: Axis.horizontal,
                                            child: Row(
                                              children: seasons.map((s) {
                                                final isSel = s == selectedSeason;
                                                return Padding(
                                                  padding: const EdgeInsets.only(right: 8, left: 4),
                                                  child: TvFocusable(
                                                    autofocus: isSel,
                                                    borderRadius: BorderRadius.circular(12),
                                                    onTap: () => setState(() => selectedSeason = s),
                                                    builder: (isF) => Container(
                                                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                                      decoration: BoxDecoration(
                                                        color: isF
                                                            ? const Color(0xFF42C2F5)
                                                            : (isSel ? const Color(0xFF22A7F0) : Colors.white12),
                                                        borderRadius: BorderRadius.circular(12),
                                                        border: Border.all(
                                                          color: isF ? Colors.white : Colors.transparent,
                                                          width: 2,
                                                        ),
                                                      ),
                                                      child: Text(
                                                        '${widget.t('season')} $s',
                                                        style: const TextStyle(fontWeight: FontWeight.bold),
                                                      ),
                                                    ),
                                                  ),
                                                );
                                              }).toList(),
                                            ),
                                          ),
                                          const SizedBox(height: 16),
                                          Text('${widget.t('episodes')} (${currentEpisodes.length})',
                                              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                                          const SizedBox(height: 8),
                                          Expanded(
                                            child: ListView.builder(
                                              itemCount: currentEpisodes.length,
                                              itemBuilder: (_, i) {
                                                final ep = currentEpisodes[i];
                                                return Padding(
                                                  padding: const EdgeInsets.symmetric(vertical: 4),
                                                  child: TvFocusable(
                                                    borderRadius: BorderRadius.circular(12),
                                                    onTap: () => _playEpisode(currentEpisodes, i),
                                                    builder: (isF) => Container(
                                                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                                                      decoration: BoxDecoration(
                                                        color: isF
                                                            ? const Color(0xFF22A7F0)
                                                            : Colors.white.withValues(alpha: 0.06),
                                                        borderRadius: BorderRadius.circular(12),
                                                        border: Border.all(
                                                          color: isF ? Colors.white : Colors.white12,
                                                          width: isF ? 2 : 1,
                                                        ),
                                                      ),
                                                      child: Row(
                                                        children: [
                                                          const Icon(Icons.play_circle_fill,
                                                              color: Colors.white, size: 28),
                                                          const SizedBox(width: 12),
                                                          Expanded(
                                                            child: Column(
                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                              children: [
                                                                Text(
                                                                  ep.title,
                                                                  maxLines: 1,
                                                                  overflow: TextOverflow.ellipsis,
                                                                  style: const TextStyle(
                                                                      fontSize: 14, fontWeight: FontWeight.bold),
                                                                ),
                                                                if (ep.duration.isNotEmpty)
                                                                  Text(ep.duration,
                                                                      style: const TextStyle(
                                                                          fontSize: 11, color: Colors.white70)),
                                                              ],
                                                            ),
                                                          ),
                                                          Text('${widget.t('episode')} ${ep.episodeNum}',
                                                              style: const TextStyle(fontSize: 11, color: Colors.white60)),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                );
                                              },
                                            ),
                                          ),
                                        ],
                                      ),
                              ),
                            ],
                          ),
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

// ======================= مشغل الفيديو بملء الشاشة =======================
class PlayerScreen extends StatefulWidget {
  final List<IptvItem> playlist;
  final int initialIndex;
  final double brightness;
  final double contrast;
  final double saturation;
  final String Function(String) t;

  const PlayerScreen({
    super.key,
    required this.playlist,
    required this.initialIndex,
    required this.brightness,
    required this.contrast,
    required this.saturation,
    required this.t,
  });

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  late final Player player;
  late final VideoController controller;
  late final List<IptvItem> _playable;
  late int currentIndex;
  bool showOverlay = true;
  bool isBuffering = true;
  bool isPlaying = true;
  Duration _position = Duration.zero;
  Duration _duration = Duration.zero;
  String? streamError;
  Timer? _hideTimer;
  StreamSubscription<bool>? _bufferSub;
  StreamSubscription<bool>? _playingSub;
  StreamSubscription<Duration>? _posSub;
  StreamSubscription<Duration>? _durSub;
  StreamSubscription<String>? _errSub;
  final FocusNode _playBtnFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    _playable = filterPlayablePlaylist(widget.playlist);
    if (_playable.isEmpty) {
      currentIndex = 0;
    } else {
      final requested = widget.initialIndex.clamp(0, widget.playlist.length - 1);
      final targetId = widget.playlist[requested].id;
      final mapped = _playable.indexWhere((e) => e.id == targetId);
      currentIndex = mapped >= 0 ? mapped : 0;
    }

    player = Player(
      configuration: const PlayerConfiguration(
        bufferSize: 12 * 1024 * 1024,
      ),
    );
    controller = VideoController(
      player,
      configuration: const VideoControllerConfiguration(
        enableHardwareAcceleration: true,
      ),
    );
    _bufferSub = player.stream.buffering.listen((b) {
      if (mounted) setState(() => isBuffering = b);
    });
    _playingSub = player.stream.playing.listen((p) {
      if (mounted) setState(() => isPlaying = p);
    });
    _posSub = player.stream.position.listen((p) {
      if (mounted) setState(() => _position = p);
    });
    _durSub = player.stream.duration.listen((d) {
      if (mounted) setState(() => _duration = d);
    });
    _errSub = player.stream.error.listen((err) {
      if (mounted && err.isNotEmpty) {
        setState(() {
          streamError = err;
          isBuffering = false;
        });
      }
    });
    _playCurrent();
  }

  void _playCurrent() {
    if (_playable.isEmpty) return;
    final item = _playable[currentIndex];
    setState(() {
      streamError = null;
      isBuffering = true;
      _position = Duration.zero;
      _duration = Duration.zero;
    });
    player.open(Media(item.url));
    _showOverlayTemp(focusDefault: true);
  }

  void _nextChannel() {
    if (_playable.length <= 1) return;
    setState(() => currentIndex = (currentIndex + 1) % _playable.length);
    _playCurrent();
  }

  void _prevChannel() {
    if (_playable.length <= 1) return;
    setState(() => currentIndex = (currentIndex - 1 + _playable.length) % _playable.length);
    _playCurrent();
  }

  void _seekRelative(Duration offset) {
    if (_duration <= Duration.zero) return;
    var next = _position + offset;
    if (next < Duration.zero) next = Duration.zero;
    if (next > _duration) next = _duration;
    player.seek(next);
    _resetHideTimer();
  }

  void _resetHideTimer() {
    _hideTimer?.cancel();
    _hideTimer = Timer(const Duration(seconds: 7), () {
      if (mounted) setState(() => showOverlay = false);
    });
  }

  void _showOverlayTemp({bool focusDefault = false}) {
    final wasHidden = !showOverlay;
    if (wasHidden || focusDefault) {
      setState(() => showOverlay = true);
    }
    if (wasHidden || focusDefault) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && showOverlay) {
          _playBtnFocus.requestFocus();
        }
      });
    }
    _resetHideTimer();
  }

  void _showSubtitleDialog() {
    _hideTimer?.cancel();
    final tracks = player.state.tracks.subtitle
        .where((t) => t.id != 'no' && t.id != 'auto')
        .toList();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF141826),
        title: Text(widget.t('subtitles')),
        content: SizedBox(
          width: 340,
          child: ListView(
            shrinkWrap: true,
            children: [
              TvFocusable(
                autofocus: true,
                borderRadius: BorderRadius.circular(10),
                onTap: () {
                  player.setSubtitleTrack(SubtitleTrack.no());
                  Navigator.pop(ctx);
                },
                builder: (isF) => Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: isF ? const Color(0xFF22A7F0) : Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.subtitles_off, color: Colors.redAccent),
                      const SizedBox(width: 10),
                      Text(widget.t('sub_off')),
                    ],
                  ),
                ),
              ),
              const Divider(color: Colors.white12),
              if (tracks.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(widget.t('no_tracks'), style: const TextStyle(color: Colors.white60)),
                ),
              ...tracks.map((track) {
                final label = track.title ?? track.language ?? 'Track ${track.id}';
                final isSelected = player.state.track.subtitle.id == track.id;
                return TvFocusable(
                  borderRadius: BorderRadius.circular(10),
                  onTap: () {
                    player.setSubtitleTrack(track);
                    Navigator.pop(ctx);
                  },
                  builder: (isF) => Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    margin: const EdgeInsets.symmetric(vertical: 2),
                    decoration: BoxDecoration(
                      color: isF ? const Color(0xFF22A7F0) : Colors.transparent,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          isSelected ? Icons.check_circle : Icons.subtitles,
                          color: isSelected ? Colors.greenAccent : Colors.white70,
                        ),
                        const SizedBox(width: 10),
                        Expanded(child: Text(label)),
                      ],
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(widget.t('close'))),
        ],
      ),
    ).then((_) {
      if (mounted) _showOverlayTemp();
    });
  }

  void _showAudioDialog() {
    _hideTimer?.cancel();
    final tracks = player.state.tracks.audio
        .where((t) => t.id != 'no' && t.id != 'auto')
        .toList();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF141826),
        title: Text(widget.t('audio')),
        content: SizedBox(
          width: 340,
          child: tracks.isEmpty
              ? Text(widget.t('no_tracks'), style: const TextStyle(color: Colors.white60))
              : ListView(
                  shrinkWrap: true,
                  children: tracks.map((track) {
                    final label = track.title ?? track.language ?? 'Audio ${track.id}';
                    final isSelected = player.state.track.audio.id == track.id;
                    return TvFocusable(
                      autofocus: isSelected || track == tracks.first,
                      borderRadius: BorderRadius.circular(10),
                      onTap: () {
                        player.setAudioTrack(track);
                        Navigator.pop(ctx);
                      },
                      builder: (isF) => Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        margin: const EdgeInsets.symmetric(vertical: 2),
                        decoration: BoxDecoration(
                          color: isF ? const Color(0xFF22A7F0) : Colors.transparent,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              isSelected ? Icons.check_circle : Icons.audiotrack,
                              color: isSelected ? Colors.greenAccent : Colors.white70,
                            ),
                            const SizedBox(width: 10),
                            Expanded(child: Text(label)),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(widget.t('close'))),
        ],
      ),
    ).then((_) {
      if (mounted) _showOverlayTemp();
    });
  }

  Widget _playerBtn(IconData icon, VoidCallback onTap,
      {Color color = Colors.white, FocusNode? focusNode, bool auto = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Focus(
        focusNode: focusNode,
        autofocus: auto,
        onKeyEvent: (node, event) {
          if (event is KeyDownEvent) {
            _resetHideTimer();
            if (event.logicalKey == LogicalKeyboardKey.select ||
                event.logicalKey == LogicalKeyboardKey.enter ||
                event.logicalKey == LogicalKeyboardKey.gameButtonA) {
              onTap();
              return KeyEventResult.handled;
            }
          }
          return KeyEventResult.ignored;
        },
        child: Builder(
          builder: (context) {
            final isF = Focus.of(context).hasFocus;
            return GestureDetector(
              onTap: onTap,
              child: AnimatedScale(
                scale: isF ? 1.12 : 1.0,
                duration: const Duration(milliseconds: 120),
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: isF ? const Color(0xFF22A7F0) : Colors.white.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: isF ? Colors.white : Colors.transparent, width: 2.2),
                  ),
                  child: Icon(icon, color: isF ? Colors.white : color, size: 22),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  void dispose() {
    _hideTimer?.cancel();
    _bufferSub?.cancel();
    _playingSub?.cancel();
    _posSub?.cancel();
    _durSub?.cancel();
    _errSub?.cancel();
    _playBtnFocus.dispose();
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_playable.isEmpty) {
      return Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(widget.t('play_error'), style: const TextStyle(color: Colors.white70)),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: Text(widget.t('close')),
              ),
            ],
          ),
        ),
      );
    }

    final item = _playable[currentIndex];
    final isVod = _duration > Duration.zero;
    final maxMs = isVod ? _duration.inMilliseconds.toDouble() : 1.0;
    final posMs = isVod ? _position.inMilliseconds.toDouble().clamp(0.0, maxMs) : 0.0;

    return Focus(
      autofocus: true,
      onKeyEvent: (node, event) {
        if (event is KeyDownEvent) {
          if (showOverlay) {
            _resetHideTimer();
          }
          if (event.logicalKey == LogicalKeyboardKey.channelUp ||
              (!isVod && event.logicalKey == LogicalKeyboardKey.arrowUp)) {
            _nextChannel();
            return KeyEventResult.handled;
          } else if (event.logicalKey == LogicalKeyboardKey.channelDown ||
              (!isVod && event.logicalKey == LogicalKeyboardKey.arrowDown)) {
            _prevChannel();
            return KeyEventResult.handled;
          } else if (event.logicalKey == LogicalKeyboardKey.mediaPlayPause) {
            player.playOrPause();
            _showOverlayTemp();
            return KeyEventResult.handled;
          } else if (!showOverlay &&
              (event.logicalKey == LogicalKeyboardKey.select ||
                  event.logicalKey == LogicalKeyboardKey.enter ||
                  event.logicalKey == LogicalKeyboardKey.arrowLeft ||
                  event.logicalKey == LogicalKeyboardKey.arrowRight ||
                  event.logicalKey == LogicalKeyboardKey.arrowUp ||
                  event.logicalKey == LogicalKeyboardKey.arrowDown)) {
            _showOverlayTemp(focusDefault: true);
            return KeyEventResult.handled;
          }
        }
        return KeyEventResult.ignored;
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        body: GestureDetector(
          onTap: () => _showOverlayTemp(focusDefault: !showOverlay),
          child: Stack(
            children: [
              Center(
                child: ColorFiltered(
                  colorFilter: ColorFilter.matrix(
                    buildColorFilterMatrix(
                      brightness: widget.brightness,
                      contrast: widget.contrast,
                      saturation: widget.saturation,
                    ),
                  ),
                  child: Video(controller: controller, controls: NoVideoControls),
                ),
              ),
              if (streamError != null)
                Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                    decoration: BoxDecoration(
                      color: Colors.black87,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: Colors.redAccent),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.error_outline, color: Colors.redAccent, size: 42),
                        const SizedBox(height: 10),
                        Text(widget.t('play_error'), style: const TextStyle(color: Colors.white, fontSize: 15)),
                        const SizedBox(height: 14),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ElevatedButton.icon(
                              onPressed: _playCurrent,
                              icon: const Icon(Icons.refresh),
                              label: Text(widget.t('retry')),
                            ),
                            const SizedBox(width: 10),
                            OutlinedButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text(widget.t('close')),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                )
              else if (isBuffering)
                const Center(
                  child: CircularProgressIndicator(color: Color(0xFF42C2F5)),
                ),
              if (showOverlay)
                Positioned(
                  bottom: 24,
                  left: 24,
                  right: 24,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.84),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: Colors.white24),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (isVod) ...[
                          Row(
                            children: [
                              Text(formatDuration(_position),
                                  style: const TextStyle(fontSize: 11, color: Colors.white70)),
                              Expanded(
                                child: Slider(
                                  value: posMs,
                                  min: 0.0,
                                  max: maxMs,
                                  activeColor: const Color(0xFF42C2F5),
                                  onChanged: (v) {
                                    player.seek(Duration(milliseconds: v.round()));
                                    _resetHideTimer();
                                  },
                                ),
                              ),
                              Text(formatDuration(_duration),
                                  style: const TextStyle(fontSize: 11, color: Colors.white70)),
                            ],
                          ),
                          const SizedBox(height: 4),
                        ],
                        Row(
                          children: [
                            if (_playable.length > 1)
                              _playerBtn(Icons.skip_previous, _prevChannel),
                            if (isVod)
                              _playerBtn(Icons.replay_10, () => _seekRelative(const Duration(seconds: -10))),
                            _playerBtn(
                              isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                              () {
                                player.playOrPause();
                                _resetHideTimer();
                              },
                              focusNode: _playBtnFocus,
                              auto: true,
                            ),
                            if (isVod)
                              _playerBtn(Icons.forward_10, () => _seekRelative(const Duration(seconds: 10))),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    item.name,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Colors.white),
                                  ),
                                  if (_playable.length > 1)
                                    Text('${currentIndex + 1} / ${_playable.length}',
                                        style: const TextStyle(fontSize: 12, color: Colors.white60)),
                                ],
                              ),
                            ),
                            _playerBtn(Icons.subtitles, _showSubtitleDialog),
                            _playerBtn(Icons.audiotrack, _showAudioDialog),
                            if (_playable.length > 1)
                              _playerBtn(Icons.skip_next, _nextChannel),
                            _playerBtn(Icons.close, () => Navigator.pop(context), color: Colors.redAccent),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
