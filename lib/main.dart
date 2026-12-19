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

// ======================= عنصر قابل للتركيز بالريموت (يمرر isFocused) =======================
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
          scale: _isFocused ? 1.06 : 1.0,
          duration: const Duration(milliseconds: 140),
          child: widget.builder(_isFocused),
        ),
      ),
    );
  }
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
        final catNameMap = {for (var c in liveCats) c.id: c.name.toLowerCase()};

        for (final e in data) {
          final id = e['stream_id'].toString();
          final type = (e['stream_type'] ?? '').toString().toLowerCase();
          final catId = e['category_id']?.toString() ?? '0';
          final nameLower = (e['name'] ?? '').toString().toLowerCase();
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
            name: e['name'] ?? 'Channel',
            url: '$base/live/$username/$password/$id.ts',
            logo: e['stream_icon'] ?? '',
            category: isRadio ? 'radio' : 'live',
            categoryId: catId,
          );
          if (isRadio) {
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
        final List<IptvItem> parsedRadio = [];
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
            final grpLow = currentGroup.toLowerCase();
            final nmLow = currentName.toLowerCase();
            final isRadio = grpLow.contains('radio') ||
                grpLow.contains('fm') ||
                grpLow.contains('راديو') ||
                nmLow.contains('radio') ||
                nmLow.contains(' fm ');
            final item = IptvItem(
              id: 'm3u_${c++}',
              name: currentName,
              url: line.trim(),
              logo: currentLogo,
              category: isRadio ? 'radio' : 'live',
              categoryId: currentGroup,
            );
            if (isRadio) {
              parsedRadio.add(item);
            } else {
              parsed.add(item);
            }
          }
        }
        setState(() {
          liveList = parsed;
          radioList = parsedRadio;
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

    final urlFocus = FocusNode();
    final userFocus = FocusNode();
    final passFocus = FocusNode();
    final m3uFocus = FocusNode();

    InputDecoration tvInputDec(String label) => InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.white.withOpacity(0.06),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.white24),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF42C2F5), width: 2.5),
          ),
        );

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
            child: FocusTraversalGroup(
              policy: OrderedTraversalPolicy(),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: urlCtrl,
                      focusNode: urlFocus,
                      autofocus: true,
                      keyboardType: TextInputType.url,
                      textInputAction: TextInputAction.next,
                      onSubmitted: (_) => FocusScope.of(ctx).requestFocus(userFocus),
                      decoration: tvInputDec(t('server_url')),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: userCtrl,
                      focusNode: userFocus,
                      keyboardType: TextInputType.text,
                      textInputAction: TextInputAction.next,
                      onSubmitted: (_) => FocusScope.of(ctx).requestFocus(passFocus),
                      decoration: tvInputDec(t('username')),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: passCtrl,
                      focusNode: passFocus,
                      obscureText: true,
                      keyboardType: TextInputType.visiblePassword,
                      textInputAction: TextInputAction.next,
                      onSubmitted: (_) => FocusScope.of(ctx).requestFocus(m3uFocus),
                      decoration: tvInputDec(t('password')),
                    ),
                    const Divider(height: 24, color: Colors.white24),
                    TextField(
                      controller: m3uCtrl,
                      focusNode: m3uFocus,
                      keyboardType: TextInputType.url,
                      textInputAction: TextInputAction.done,
                      decoration: tvInputDec(t('m3u_url')),
                    ),
                  ],
                ),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(t('cancel')),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF22A7F0),
                foregroundColor: Colors.white,
              ),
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
                if (mounted) Navigator.pop(ctx);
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
          textDirection: lang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
          child: AlertDialog(
            backgroundColor: const Color(0xFF141826),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
            title: Text(t('wallpapers')),
            content: SizedBox(
              width: 420,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  GridView.builder(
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
                            child: Text(
                              w.name.split(' ').last,
                              style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Text('${t('dim')}: ${(bgDim * 100).round()}%'),
                      Expanded(
                        child: Slider(
                          value: bgDim,
                          min: 0.0,
                          max: 0.75,
                          onChanged: (v) {
                            setState(() => bgDim = v);
                            setD(() {});
                            _savePrefs();
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('OK'))],
          ),
        ),
      ),
    );
  }

  void _openSettingsDialog() {
    showDialog(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (ctx, setD) => Directionality(
          textDirection: lang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
          child: AlertDialog(
            backgroundColor: const Color(0xFF141826),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
            title: Text(t('settings')),
            content: SizedBox(
              width: 380,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Text(t('brightness')),
                      Expanded(
                        child: Slider(
                          value: brightness,
                          min: 0.5,
                          max: 1.5,
                          onChanged: (v) {
                            setState(() => brightness = v);
                            setD(() {});
                            _savePrefs();
                          },
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Text(t('contrast')),
                      Expanded(
                        child: Slider(
                          value: contrast,
                          min: 0.5,
                          max: 1.5,
                          onChanged: (v) {
                            setState(() => contrast = v);
                            setD(() {});
                            _savePrefs();
                          },
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Text(t('saturation')),
                      Expanded(
                        child: Slider(
                          value: saturation,
                          min: 0.0,
                          max: 2.0,
                          onChanged: (v) {
                            setState(() => saturation = v);
                            setD(() {});
                            _savePrefs();
                          },
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 24),
                  ElevatedButton.icon(
                    onPressed: () {
                      setState(() {
                        lockedIds.clear();
                        hiddenIds.clear();
                      });
                      _savePrefs();
                      Navigator.pop(ctx);
                    },
                    icon: const Icon(Icons.lock_open),
                    label: Text(t('reset_all')),
                  ),
                ],
              ),
            ),
            actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('OK'))],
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
                autofocus: true,
                decoration: InputDecoration(hintText: t('search_hint'), prefixIcon: const Icon(Icons.search)),
                onChanged: (v) => setD(() => query = v),
              ),
              content: SizedBox(
                width: 420,
                height: 300,
                child: ListView.builder(
                  itemCount: results.length,
                  itemBuilder: (_, i) {
                    final item = results[i];
                    return ListTile(
                      leading: const Icon(Icons.play_circle_fill, color: Color(0xFF22A7F0)),
                      title: Text(item.name, maxLines: 1, overflow: TextOverflow.ellipsis),
                      onTap: () {
                        Navigator.pop(ctx);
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
                        } else if (item.url.isNotEmpty) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => PlayerScreen(
                                playlist: results,
                                initialIndex: i,
                                brightness: brightness,
                                contrast: contrast,
                                saturation: saturation,
                                t: t,
                              ),
                            ),
                          );
                        }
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

  void _openCategoryScreen(String title, List<IptvCategory> cats, List<IptvItem> items, {bool isPoster = false}) {
    final visible = items.where((e) => !hiddenIds.contains(e.id)).toList();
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

  // البطاقات الخمسة: لون أساسي فضي موحّد للجميع + لون مخصص لكل بطاقة عند التمرير بالريموت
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
                  ? LinearGradient(
                      colors: focusColors,
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    )
                  : const LinearGradient(
                      colors: [Color(0xFF4A5060), Color(0xFF2B303C)],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
              border: Border.all(
                color: isFocused ? Colors.white : Colors.white.withOpacity(0.18),
                width: isFocused ? 2.5 : 1.0,
              ),
              boxShadow: isFocused
                  ? [
                      BoxShadow(
                        color: focusColors.first.withOpacity(0.70),
                        blurRadius: 18,
                        spreadRadius: 1,
                      ),
                    ]
                  : null,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: isFocused
                        ? Colors.white.withOpacity(0.24)
                        : Colors.white.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    icon,
                    size: 26,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    color: isFocused ? Colors.white.withOpacity(0.95) : Colors.white70,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: isFocused ? Colors.white : Colors.black.withOpacity(0.28),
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
            color: isFocused
                ? const Color(0xFF22A7F0)
                : const Color(0xFF171924).withOpacity(0.85),
            borderRadius: BorderRadius.circular(19),
            border: Border.all(
              color: isFocused ? Colors.white : Colors.white.withOpacity(0.10),
              width: isFocused ? 2.0 : 1.0,
            ),
            boxShadow: isFocused
                ? [
                    BoxShadow(
                      color: const Color(0xFF42C2F5).withOpacity(0.55),
                      blurRadius: 12,
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 15, color: isFocused ? Colors.white : Colors.white70),
              if (label.isNotEmpty) ...[
                const SizedBox(width: 6),
                Text(label,
                    style: const TextStyle(
                        fontSize: 12, fontWeight: FontWeight.w600, color: Colors.white)),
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
        .where((e) => favorites.contains(e.id))
        .toList();
    final timeStr = _formatTime(_now);
    final dateStr = _formatDate(_now);

    return Directionality(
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
            color: Colors.black.withOpacity(bgDim),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              timeStr,
                              style: const TextStyle(
                                  fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                            ),
                            Text(
                              dateStr,
                              style: const TextStyle(fontSize: 11, color: Colors.white70),
                            ),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.32),
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(color: Colors.white.withOpacity(0.12)),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Speed iptv OS',
                                style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
                              ),
                              SizedBox(width: 6),
                              CircleAvatar(radius: 3, backgroundColor: Color(0xFF42C2F5)),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Speed iptv',
                          style: TextStyle(
                            fontSize: 34,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                            letterSpacing: 0.4,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF42C2F5), Color(0xFF1E88E5)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(14),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF42C2F5).withOpacity(0.45),
                                blurRadius: 14,
                              ),
                            ],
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
                          color: isFocused
                              ? const Color(0xFF22A7F0)
                              : Colors.black.withOpacity(0.30),
                          borderRadius: BorderRadius.circular(17),
                          border: Border.all(
                            color: isFocused ? Colors.white : Colors.white.withOpacity(0.14),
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
                        color: Colors.black.withOpacity(0.32),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.white.withOpacity(0.10)),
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
                          Text(expDate, style: const TextStyle(fontSize: 11, color: Colors.white)),
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 10),
                            child: Text('|', style: TextStyle(color: Colors.white24)),
                          ),
                          const Icon(Icons.devices, size: 13, color: Colors.white70),
                          const SizedBox(width: 5),
                          Text('0 ${t('screens_used')}',
                              style: const TextStyle(fontSize: 11, color: Colors.white70)),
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
                          onTap: () => _openCategoryScreen(t('live'), liveCats, liveList),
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
                            if (serverUrl.isNotEmpty) _connectXtream();
                            if (m3uUrl.isNotEmpty) _connectM3u();
                          }),
                          _bottomToolPill(Icons.person_outline, t('servers'), _openAddServerDialog),
                          _bottomToolPill(Icons.search, t('search'), _openSearchDialog),
                          _bottomToolPill(Icons.language, t('lang_btn'), _cycleLanguage),
                          _bottomToolPill(Icons.palette_outlined, t('wallpapers'), _openWallpapersDialog),
                          _bottomToolPill(Icons.settings_outlined, t('settings'), _openSettingsDialog),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      t('footer'),
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 10, color: Colors.white54),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ======================= شاشة الباقات والقنوات/الأفلام =======================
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

  Future<bool> _verifyPin() async {
    final ctrl = TextEditingController();
    bool ok = false;
    await showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF141826),
        title: Text(widget.t('enter_pin')),
        content: TextField(controller: ctrl, obscureText: true, keyboardType: TextInputType.number),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(widget.t('cancel'))),
          ElevatedButton(
            onPressed: () {
              if (ctrl.text == widget.pinCode) ok = true;
              Navigator.pop(ctx);
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
    return ok;
  }

  Future<void> _openItem(IptvItem item, List<IptvItem> playlist, int index) async {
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

    if (item.url.isEmpty) return;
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
    final filtered = selectedCatId == 'ALL'
        ? widget.items
        : widget.items.where((e) => e.categoryId == selectedCatId).toList();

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
              width: 240,
              color: const Color(0xFF121520),
              child: ListView(
                children: [
                  ListTile(
                    autofocus: true,
                    focusColor: const Color(0xFF22A7F0).withOpacity(0.45),
                    selected: selectedCatId == 'ALL',
                    selectedTileColor: const Color(0xFF22A7F0).withOpacity(0.22),
                    title: Text(widget.t('all_cat'),
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    trailing: Text('${widget.items.length}',
                        style: const TextStyle(color: Colors.white54, fontSize: 12)),
                    onTap: () => setState(() => selectedCatId = 'ALL'),
                  ),
                  const Divider(height: 1, color: Colors.white12),
                  ...widget.categories.map((c) {
                    final count = widget.items.where((e) => e.categoryId == c.id).length;
                    final isSel = selectedCatId == c.id;
                    return ListTile(
                      focusColor: const Color(0xFF22A7F0).withOpacity(0.45),
                      selected: isSel,
                      selectedTileColor: const Color(0xFF22A7F0).withOpacity(0.22),
                      title: Text(c.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              fontSize: 13,
                              color: isSel ? const Color(0xFF42C2F5) : Colors.white)),
                      trailing: Text('$count',
                          style: const TextStyle(color: Colors.white38, fontSize: 11)),
                      onTap: () => setState(() => selectedCatId = c.id),
                    );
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
                            onTap: () => _openItem(item, filtered, i),
                            builder: (isFocused) => Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                border: isFocused
                                    ? Border.all(color: Colors.white, width: 3.0)
                                    : Border.all(color: Colors.transparent, width: 1.0),
                                boxShadow: isFocused
                                    ? [
                                        BoxShadow(
                                          color: const Color(0xFF42C2F5).withOpacity(0.65),
                                          blurRadius: 14,
                                        ),
                                      ]
                                    : null,
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(11),
                                child: Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    item.logo.isNotEmpty
                                        ? Image.network(item.logo,
                                            fit: BoxFit.cover,
                                            errorBuilder: (_, __, ___) =>
                                                Container(color: const Color(0xFF1A1E2E), child: const Icon(Icons.movie, size: 38)))
                                        : Container(color: const Color(0xFF1A1E2E), child: const Icon(Icons.movie, size: 38)),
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
                                          IconButton(
                                            icon: Icon(isFav ? Icons.star : Icons.star_border, color: Colors.amber, size: 19),
                                            onPressed: () {
                                              widget.onToggleFavorite(item.id);
                                              setState(() {});
                                            },
                                          ),
                                          IconButton(
                                            icon: Icon(isLocked ? Icons.lock : Icons.lock_open,
                                                color: isLocked ? Colors.redAccent : Colors.white70, size: 17),
                                            onPressed: () {
                                              widget.onToggleLock(item.id);
                                              setState(() {});
                                            },
                                          ),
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
                        itemCount: filtered.length,
                        itemBuilder: (_, i) {
                          final item = filtered[i];
                          final isFav = widget.favorites.contains(item.id);
                          final isLocked = widget.lockedIds.contains(item.id);
                          return ListTile(
                            autofocus: i == 0 && widget.categories.isEmpty,
                            focusColor: const Color(0xFF22A7F0).withOpacity(0.45),
                            leading: item.logo.isNotEmpty
                                ? Image.network(item.logo,
                                    width: 42,
                                    height: 42,
                                    errorBuilder: (_, __, ___) => const Icon(Icons.tv))
                                : const Icon(Icons.tv),
                            title: Text(item.name),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: Icon(isFav ? Icons.star : Icons.star_border, color: Colors.amber),
                                  onPressed: () {
                                    widget.onToggleFavorite(item.id);
                                    setState(() {});
                                  },
                                ),
                                IconButton(
                                  icon: Icon(isLocked ? Icons.lock : Icons.lock_open,
                                      color: isLocked ? Colors.redAccent : Colors.white60),
                                  onPressed: () {
                                    widget.onToggleLock(item.id);
                                    setState(() {});
                                  },
                                ),
                                IconButton(
                                  icon: const Icon(Icons.visibility_off, color: Colors.white38),
                                  onPressed: () {
                                    widget.onHide(item.id);
                                    setState(() => widget.items.remove(item));
                                  },
                                ),
                              ],
                            ),
                            onTap: () => _openItem(item, filtered, i),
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
      setState(() => isLoading = false);
      return;
    }
    try {
      final base = widget.serverUrl.endsWith('/')
          ? widget.serverUrl.substring(0, widget.serverUrl.length - 1)
          : widget.serverUrl;
      final res = await http.get(Uri.parse(
          '$base/player_api.php?username=${widget.username}&password=${widget.password}&action=get_vod_info&vod_id=${widget.item.streamId}'));
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        final info = data['info'] ?? {};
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
    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0D18),
      body: Stack(
        fit: StackFit.expand,
        children: [
          if (widget.item.logo.isNotEmpty)
            Image.network(widget.item.logo,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const SizedBox()),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF0A0D18).withOpacity(0.95),
                  const Color(0xFF0A0D18).withOpacity(0.80),
                  const Color(0xFF0A0D18).withOpacity(0.98),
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
                                    errorBuilder: (_, __, ___) => Container(
                                        color: const Color(0xFF1A1E2E),
                                        child: const Icon(Icons.movie, size: 54)))
                                : Container(
                                    color: const Color(0xFF1A1E2E),
                                    child: const Icon(Icons.movie, size: 54)),
                          ),
                        ),
                        const SizedBox(width: 28),
                        Expanded(
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(widget.item.name,
                                    style: const TextStyle(
                                        fontSize: 28,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white)),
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
                                          backgroundColor: Colors.amber.withOpacity(0.2),
                                          label: Text('⭐ $rating',
                                              style: const TextStyle(color: Colors.amber)),
                                        ),
                                      if (releaseDate.isNotEmpty) Chip(label: Text(releaseDate)),
                                      if (duration.isNotEmpty) Chip(label: Text(duration)),
                                      if (genre.isNotEmpty) Chip(label: Text(genre)),
                                    ],
                                  ),
                                  const SizedBox(height: 18),
                                  Text(
                                    plot.isNotEmpty ? plot : widget.t('no_plot'),
                                    style: const TextStyle(
                                        fontSize: 15, height: 1.6, color: Colors.white70),
                                  ),
                                  if (cast.isNotEmpty) ...[
                                    const SizedBox(height: 14),
                                    Text('${widget.t('cast')}: $cast',
                                        style: const TextStyle(
                                            fontSize: 13, color: Colors.white54)),
                                  ],
                                ],
                                const SizedBox(height: 26),
                                Row(
                                  children: [
                                    ElevatedButton.icon(
                                      autofocus: true,
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: const Color(0xFF22A7F0),
                                        foregroundColor: Colors.white,
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 28, vertical: 14),
                                        shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(14)),
                                      ),
                                      icon: const Icon(Icons.play_arrow_rounded, size: 28),
                                      label: Text(widget.t('watch_movie'),
                                          style: const TextStyle(
                                              fontSize: 17, fontWeight: FontWeight.bold)),
                                      onPressed: () {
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
                                    ),
                                    const SizedBox(width: 14),
                                    IconButton(
                                      iconSize: 32,
                                      icon: Icon(
                                        fav ? Icons.star : Icons.star_border,
                                        color: Colors.amber,
                                      ),
                                      onPressed: () {
                                        widget.onToggleFavorite();
                                        setState(() => fav = !fav);
                                      },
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

// ======================= مشغل الفيديو (تبديل القنوات + الترجمة + الصوت) =======================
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
  late int currentIndex;
  bool showOverlay = true;
  Timer? _hideTimer;
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    currentIndex = widget.initialIndex;
    player = Player();
    controller = VideoController(player);
    _playCurrent();
  }

  void _playCurrent() {
    final item = widget.playlist[currentIndex];
    if (item.url.isNotEmpty) {
      player.open(Media(item.url));
    }
    _showOverlayTemp();
  }

  void _nextChannel() {
    if (widget.playlist.length <= 1) return;
    setState(() {
      currentIndex = (currentIndex + 1) % widget.playlist.length;
    });
    _playCurrent();
  }

  void _prevChannel() {
    if (widget.playlist.length <= 1) return;
    setState(() {
      currentIndex = (currentIndex - 1 + widget.playlist.length) % widget.playlist.length;
    });
    _playCurrent();
  }

  void _showOverlayTemp() {
    _hideTimer?.cancel();
    setState(() => showOverlay = true);
    _hideTimer = Timer(const Duration(seconds: 4), () {
      if (mounted) setState(() => showOverlay = false);
    });
  }

  void _showSubtitleDialog() {
    final tracks = player.state.tracks.subtitle;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF141826),
        title: Text(widget.t('subtitles')),
        content: SizedBox(
          width: 320,
          child: ListView(
            shrinkWrap: true,
            children: [
              ListTile(
                leading: const Icon(Icons.subtitles_off, color: Colors.redAccent),
                title: Text(widget.t('sub_off')),
                onTap: () {
                  player.setSubtitleTrack(SubtitleTrack.no());
                  Navigator.pop(ctx);
                },
              ),
              const Divider(color: Colors.white12),
              ...tracks.where((t) => t.id != 'no' && t.id != 'auto').map((track) {
                final label = track.title ?? track.language ?? 'Track ${track.id}';
                final isSelected = player.state.track.subtitle.id == track.id;
                return ListTile(
                  leading: Icon(
                    isSelected ? Icons.check_circle : Icons.subtitles,
                    color: isSelected ? const Color(0xFF42C2F5) : Colors.white70,
                  ),
                  title: Text(label),
                  onTap: () {
                    player.setSubtitleTrack(track);
                    Navigator.pop(ctx);
                  },
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  void _showAudioDialog() {
    final tracks = player.state.tracks.audio;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF141826),
        title: Text(widget.t('audio')),
        content: SizedBox(
          width: 320,
          child: ListView(
            shrinkWrap: true,
            children: tracks.where((t) => t.id != 'no' && t.id != 'auto').map((track) {
              final label = track.title ?? track.language ?? 'Audio ${track.id}';
              final isSelected = player.state.track.audio.id == track.id;
              return ListTile(
                leading: Icon(
                  isSelected ? Icons.check_circle : Icons.audiotrack,
                  color: isSelected ? const Color(0xFF42C2F5) : Colors.white70,
                ),
                title: Text(label),
                onTap: () {
                  player.setAudioTrack(track);
                  Navigator.pop(ctx);
                },
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _hideTimer?.cancel();
    _focusNode.dispose();
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.playlist[currentIndex];
    final b = (widget.brightness - 1.0) * 255.0;
    final c = widget.contrast;

    return Focus(
      focusNode: _focusNode,
      autofocus: true,
      onKeyEvent: (node, event) {
        if (event is KeyDownEvent) {
          if (event.logicalKey == LogicalKeyboardKey.arrowUp ||
              event.logicalKey == LogicalKeyboardKey.channelUp) {
            _nextChannel();
            return KeyEventResult.handled;
          } else if (event.logicalKey == LogicalKeyboardKey.arrowDown ||
              event.logicalKey == LogicalKeyboardKey.channelDown) {
            _prevChannel();
            return KeyEventResult.handled;
          } else if (event.logicalKey == LogicalKeyboardKey.select ||
              event.logicalKey == LogicalKeyboardKey.enter) {
            _showOverlayTemp();
            return KeyEventResult.handled;
          }
        }
        return KeyEventResult.ignored;
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        body: GestureDetector(
          onTap: _showOverlayTemp,
          child: Stack(
            children: [
              Center(
                child: ColorFiltered(
                  colorFilter: ColorFilter.matrix([
                    c, 0, 0, 0, b,
                    0, c, 0, 0, b,
                    0, 0, c, 0, b,
                    0, 0, 0, 1, 0,
                  ]),
                  child: Video(controller: controller),
                ),
              ),
              if (showOverlay)
                Positioned(
                  bottom: 24,
                  left: 24,
                  right: 24,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.78),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: Colors.white24),
                    ),
                    child: Row(
                      children: [
                        if (widget.playlist.length > 1)
                          IconButton(
                            icon: const Icon(Icons.skip_previous, color: Colors.white, size: 28),
                            onPressed: _prevChannel,
                          ),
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
                                style: const TextStyle(
                                    fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                              ),
                              if (widget.playlist.length > 1)
                                Text(
                                  '${currentIndex + 1} / ${widget.playlist.length}',
                                  style: const TextStyle(fontSize: 12, color: Colors.white60),
                                ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.subtitles, color: Colors.white),
                          tooltip: widget.t('subtitles'),
                          onPressed: _showSubtitleDialog,
                        ),
                        IconButton(
                          icon: const Icon(Icons.audiotrack, color: Colors.white),
                          tooltip: widget.t('audio'),
                          onPressed: _showAudioDialog,
                        ),
                        if (widget.playlist.length > 1)
                          IconButton(
                            icon: const Icon(Icons.skip_next, color: Colors.white, size: 28),
                            onPressed: _nextChannel,
                          ),
                        IconButton(
                          icon: const Icon(Icons.close, color: Colors.redAccent),
                          onPressed: () => Navigator.pop(context),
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
