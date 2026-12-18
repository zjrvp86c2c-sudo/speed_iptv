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
    'dim': 'تعتيم الخلفية',
    'enter_pin': 'أدخل رمز PIN (الافتراضي 0000)',
    'empty': 'لا توجد عناصر في هذه الباقة',
    'all_cat': 'الكل',
    'search_hint': 'ابحث عن قناة، فيلم، مسلسل...',
    'reset_all': 'إلغاء القفل والإخفاء للكل',
    'watch_movie': 'تشغيل الفيلم',
    'no_plot': 'لا توجد نبذة متوفرة لهذا الفيلم من السيرفر.',
    'cast': 'الممثلين',
    'subtitles': 'اختيار الترجمة (Subtitles)',
    'sub_off': 'إيقاف الترجمة (Off)',
    'audio': 'لغة الصوت (Audio)',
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
    'dim': 'Background Dim',
    'enter_pin': 'Enter PIN (Default 0000)',
    'empty': 'No items in this category',
    'all_cat': 'All',
    'search_hint': 'Search channels, films, series...',
    'reset_all': 'Unlock & Unhide All',
    'watch_movie': 'Watch Movie',
    'no_plot': 'No description available for this movie.',
    'cast': 'Cast',
    'subtitles': 'Subtitles',
    'sub_off': 'Off',
    'audio': 'Audio Track',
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
    'dim': 'Achtergrond Dimmen',
    'enter_pin': 'Voer PIN in (standaard 0000)',
    'empty': 'Geen items in deze groep',
    'all_cat': 'Alles',
    'search_hint': 'Zoek zenders, films, series...',
    'reset_all': 'Alles ontgrendelen',
    'watch_movie': 'Film Afspelen',
    'no_plot': 'Geen beschrijving beschikbaar.',
    'cast': 'Cast',
    'subtitles': 'Ondertiteling',
    'sub_off': 'Uit',
    'audio': 'Audio',
  },
  'tr': {
    'app': 'Speed iptv',
    'playlist': 'Mevcut liste',
    'no_server': 'Bağlı değil',
    'active': 'Aktif',
    'inactive': 'Pasif',
    'screens_used': 'ekrandan 0 kullanımda',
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
    'dim': 'Arka Plan Karartma',
    'enter_pin': 'PIN girin (Varsayılan 0000)',
    'empty': 'Bu kategoride içerik yok',
    'all_cat': 'Tümü',
    'search_hint': 'Kanal, film, dizi ara...',
    'reset_all': 'Tüm Kilitleri Kaldır',
    'watch_movie': 'Filmi İzle',
    'no_plot': 'Bu film için özet bulunamadı.',
    'cast': 'Oyuncular',
    'subtitles': 'Altyazı',
    'sub_off': 'Kapalı',
    'audio': 'Ses Dili',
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

class SpeedIptvApp extends StatelessWidget {
  const SpeedIptvApp({super.key});

  @override
  Widget build(BuildContext context) {
    final baseTheme = ThemeData.dark();
    return MaterialApp(
      title: 'Speed iptv',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF1F1638),
        colorScheme: const ColorScheme.dark(primary: Color(0xFF22A7F0)),
        fontFamily: GoogleFonts.cairo().fontFamily,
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

  String serverUrl = '';
  String username = '';
  String password = '';
  String m3uUrl = '';
  String playlistName = '';
  String expDate = 'Dec 31, 2027';
  bool isConnected = false;
  bool isLoading = false;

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

  @override
  void initState() {
    super.initState();
    _clockTimer = Timer.periodic(const Duration(seconds: 15), (_) {
      if (mounted) setState(() => _now = DateTime.now());
    });
    _loadPrefs();
  }

  @override
  void dispose() {
    _clockTimer.cancel();
    super.dispose();
  }

  String _formatTime(DateTime d) {
    final h = d.hour;
    final m = d.minute.toString().padLeft(2, '0');
    final h12 = h == 0 ? 12 : (h > 12 ? h - 12 : h);
    final suffix = lang == 'ar' ? (h >= 12 ? 'م' : 'ص') : (h >= 12 ? 'PM' : 'AM');
    return '$h12:$m$suffix';
  }

  String _formatDate(DateTime d) {
    const arDays = ['الإثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة', 'السبت', 'الأحد'];
    const arMonths = ['يناير', 'فبراير', 'مارس', 'أبريل', 'مايو', 'يونيو', 'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر'];
    if (lang == 'ar') {
      return '${arDays[d.weekday - 1]}، ${d.day}${arMonths[d.month - 1]}';
    }
    return '${d.day}/${d.month}/${d.year}';
  }

  Future<void> _loadPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      lang = prefs.getString('lang') ?? 'ar';
      wallpaperIndex = prefs.getInt('wallpaperIndex') ?? 0;
      bgDim = prefs.getDouble('bgDim') ?? 0.05;
      brightness = prefs.getDouble('brightness') ?? 1.0;
      contrast = prefs.getDouble('contrast') ?? 1.0;
      saturation = prefs.getDouble('saturation') ?? 1.0;
      serverUrl = prefs.getString('serverUrl') ?? '';
      username = prefs.getString('username') ?? '';
      password = prefs.getString('password') ?? '';
      m3uUrl = prefs.getString('m3uUrl') ?? '';
      playlistName = prefs.getString('playlistName') ?? '';
      favorites = (prefs.getStringList('favorites') ?? []).toSet();
      lockedIds = (prefs.getStringList('lockedIds') ?? []).toSet();
      hiddenIds = (prefs.getStringList('hiddenIds') ?? []).toSet();
    });
    if (serverUrl.isNotEmpty && username.isNotEmpty && password.isNotEmpty) {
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
    await prefs.setStringList('favorites', favorites.toList());
    await prefs.setStringList('lockedIds', lockedIds.toList());
    await prefs.setStringList('hiddenIds', hiddenIds.toList());
  }

  Future<List<IptvCategory>> _fetchCats(String base, String action) async {
    try {
      final res = await http.get(Uri.parse(
          '$base/player_api.php?username=$username&password=$password&action=$action'));
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body) as List;
        return data
            .map((e) => IptvCategory(
                  id: e['category_id']?.toString() ?? '0',
                  name: e['category_name']?.toString() ?? 'Other',
                ))
            .toList();
      }
    } catch (_) {}
    return [];
  }

  Future<void> _connectXtream() async {
    setState(() => isLoading = true);
    try {
      final base = serverUrl.endsWith('/')
          ? serverUrl.substring(0, serverUrl.length - 1)
          : serverUrl;

      liveCats = await _fetchCats(base, 'get_live_categories');
      vodCats = await _fetchCats(base, 'get_vod_categories');
      seriesCats = await _fetchCats(base, 'get_series_categories');

      final liveRes = await http.get(Uri.parse(
          '$base/player_api.php?username=$username&password=$password&action=get_live_streams'));
      if (liveRes.statusCode == 200) {
        final data = jsonDecode(liveRes.body) as List;
        final List<IptvItem> l = [];
        final List<IptvItem> r = [];
        for (final e in data) {
          final id = e['stream_id'].toString();
          final type = (e['stream_type'] ?? '').toString().toLowerCase();
          final catId = e['category_id']?.toString() ?? '0';
          final item = IptvItem(
            id: 'live_$id',
            streamId: id,
            name: e['name'] ?? 'Channel',
            url: '$base/live/$username/$password/$id.ts',
            logo: e['stream_icon'] ?? '',
            category: type.contains('radio') ? 'radio' : 'live',
            categoryId: catId,
          );
          if (item.category == 'radio') {
            r.add(item);
          } else {
            l.add(item);
          }
        }
        liveList = l;
        radioList = r;
      }

      final vodRes = await http.get(Uri.parse(
          '$base/player_api.php?username=$username&password=$password&action=get_vod_streams'));
      if (vodRes.statusCode == 200) {
        final data = jsonDecode(vodRes.body) as List;
        filmsList = data.map((e) {
          final id = e['stream_id'].toString();
          final ext = e['container_extension'] ?? 'mp4';
          return IptvItem(
            id: 'film_$id',
            streamId: id,
            name: e['name'] ?? 'Film',
            url: '$base/movie/$username/$password/$id.$ext',
            logo: e['stream_icon'] ?? '',
            category: 'film',
            categoryId: e['category_id']?.toString() ?? '0',
          );
        }).toList();
      }

      final serRes = await http.get(Uri.parse(
          '$base/player_api.php?username=$username&password=$password&action=get_series'));
      if (serRes.statusCode == 200) {
        final data = jsonDecode(serRes.body) as List;
        seriesList = data.map((e) {
          final id = e['series_id'].toString();
          return IptvItem(
            id: 'series_$id',
            streamId: id,
            name: e['name'] ?? 'Series',
            url: '',
            logo: e['cover'] ?? '',
            category: 'series',
            categoryId: e['category_id']?.toString() ?? '0',
          );
        }).toList();
      }

      setState(() {
        isConnected = true;
        isLoading = false;
        playlistName = username;
      });
    } catch (_) {
      setState(() {
        isConnected = false;
        isLoading = false;
      });
    }
  }

  Future<void> _connectM3u() async {
    setState(() => isLoading = true);
    try {
      final res = await http.get(Uri.parse(m3uUrl));
      if (res.statusCode == 200) {
        final lines = const LineSplitter().convert(res.body);
        final List<IptvItem> parsed = [];
        final Map<String, IptvCategory> catMap = {};
        String currentName = '';
        String currentLogo = '';
        String currentGroup = 'Other';
        int c = 0;

        for (final line in lines) {
          if (line.startsWith('#EXTINF')) {
            final comma = line.lastIndexOf(',');
            currentName = comma != -1 ? line.substring(comma + 1).trim() : 'Channel $c';
            final logoMatch = RegExp(r'tvg-logo="([^"]*)"').firstMatch(line);
            currentLogo = logoMatch?.group(1) ?? '';
            final groupMatch = RegExp(r'group-title="([^"]*)"').firstMatch(line);
            currentGroup = groupMatch?.group(1)?.trim() ?? 'Other';
            if (currentGroup.isEmpty) currentGroup = 'Other';
            catMap[currentGroup] = IptvCategory(id: currentGroup, name: currentGroup);
          } else if (line.startsWith('http')) {
            parsed.add(IptvItem(
              id: 'm3u_${c++}',
              name: currentName,
              url: line.trim(),
              logo: currentLogo,
              category: 'live',
              categoryId: currentGroup,
            ));
          }
        }
        setState(() {
          liveList = parsed;
          liveCats = catMap.values.toList();
          isConnected = true;
          isLoading = false;
          playlistName = 'M3U Playlist';
        });
      }
    } catch (_) {
      setState(() {
        isConnected = false;
        isLoading = false;
      });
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

    showDialog(
      context: context,
      builder: (_) => Directionality(
        textDirection: lang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
        child: AlertDialog(
          backgroundColor: const Color(0xFF141826),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          title: Text(t('add_server')),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(controller: urlCtrl, decoration: InputDecoration(labelText: t('server_url'))),
                TextField(controller: userCtrl, decoration: InputDecoration(labelText: t('username'))),
                TextField(controller: passCtrl, obscureText: true, decoration: InputDecoration(labelText: t('password'))),
                const Divider(height: 28),
                TextField(controller: m3uCtrl, decoration: InputDecoration(labelText: t('m3u_url'))),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: Text(t('cancel'))),
            ElevatedButton(
              onPressed: () async {
                final prefs = await SharedPreferences.getInstance();
                serverUrl = urlCtrl.text.trim();
                username = userCtrl.text.trim();
                password = passCtrl.text.trim();
                m3uUrl = m3uCtrl.text.trim();
                await prefs.setString('serverUrl', serverUrl);
                await prefs.setString('username', username);
                await prefs.setString('password', password);
                await prefs.setString('m3uUrl', m3uUrl);
                if (mounted) Navigator.pop(context);
                if (serverUrl.isNotEmpty && username.isNotEmpty) {
                  _connectXtream();
                } else if (m3uUrl.isNotEmpty) {
                  _connectM3u();
                }
              },
              child: Text(t('save_connect')),
            ),
          ],
        ),
      ),
    );
  }

  void _openWallpapersDialog() {
    showDialog(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (ctx, setD) => Directionality(
