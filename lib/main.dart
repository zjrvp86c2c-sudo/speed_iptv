import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
    'no_server': 'لم يتم إضافة سيرفر',
    'live': 'البث المباشر',
    'films': 'الأفلام',
    'series': 'المسلسلات',
    'radio': 'الراديو',
    'favorites': 'المفضلة',
    'channels': 'قناة',
    'films_c': 'فيلم',
    'series_c': 'مسلسل',
    'stations': 'محطة',
    'items': 'عنصر',
    'refresh': 'تحديث',
    'servers': 'السيرفرات',
    'search': 'بحث',
    'lang': 'اللغة',
    'wallpapers': 'الخلفيات',
    'settings': 'الإعدادات',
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
    'no_server': 'No server added',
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
    'refresh': 'Refresh',
    'servers': 'Playlists',
    'search': 'Search',
    'lang': 'Language',
    'wallpapers': 'Wallpapers',
    'settings': 'Settings',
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
    'no_server': 'Geen server',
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
    'refresh': 'Vernieuwen',
    'servers': 'Afspeellijsten',
    'search': 'Zoeken',
    'lang': 'Taal',
    'wallpapers': 'Achtergronden',
    'settings': 'Instellingen',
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
    'no_server': 'Sunucu eklenmedi',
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
    'refresh': 'Yenile',
    'servers': 'Listeler',
    'search': 'Ara',
    'lang': 'Dil',
    'wallpapers': 'Arka Plan',
    'settings': 'Ayarlar',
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

// ======================= الخلفيات الداكنة الفخمة =======================
class AppWallpaper {
  final String name;
  final List<Color> colors;
  const AppWallpaper(this.name, this.colors);
}

const List<AppWallpaper> kWallpapers = [
  AppWallpaper('Obsidian TV', [Color(0xFF05070D), Color(0xFF0B132B), Color(0xFF050A14)]),
  AppWallpaper('Deep Space', [Color(0xFF090B1A), Color(0xFF1A103D), Color(0xFF060E1F)]),
  AppWallpaper('Midnight Blue', [Color(0xFF040C1C), Color(0xFF0D253F), Color(0xFF051322)]),
  AppWallpaper('Dark Aurora', [Color(0xFF081421), Color(0xFF113F67), Color(0xFF22163B)]),
  AppWallpaper('Royal Velvet', [Color(0xFF12071E), Color(0xFF2C0F4A), Color(0xFF0B1021)]),
  AppWallpaper('Emerald Dark', [Color(0xFF051614), Color(0xFF0B3530), Color(0xFF07131E)]),
  AppWallpaper('Sunset Dark', [Color(0xFF1B0A16), Color(0xFF42152E), Color(0xFF161329)]),
  AppWallpaper('macOS Sonoma', [Color(0xFF0E2A47), Color(0xFF0B5563), Color(0xFF1A2238)]),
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
    return MaterialApp(
      title: 'Speed iptv',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF05070D),
        colorScheme: const ColorScheme.dark(primary: Color(0xFF00B4FF)),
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
  double bgDim = 0.25;
  double brightness = 1.0;
  double contrast = 1.0;
  double saturation = 1.0;
  String pinCode = '0000';

  String serverUrl = '';
  String username = '';
  String password = '';
  String m3uUrl = '';
  String playlistName = '';
  bool isConnected = false;
  bool isLoading = false;
  String statusText = '';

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

  Future<void> _loadPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      lang = prefs.getString('lang') ?? 'ar';
      wallpaperIndex = prefs.getInt('wallpaperIndex') ?? 0;
      bgDim = prefs.getDouble('bgDim') ?? 0.25;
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
    setState(() {
      isLoading = true;
      statusText = '...';
    });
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
        statusText = '';
      });
    } catch (e) {
      setState(() {
        isConnected = false;
        isLoading = false;
        statusText = 'Error: $e';
      });
    }
  }

  Future<void> _connectM3u() async {
    setState(() {
      isLoading = true;
      statusText = '...';
    });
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
          statusText = '';
        });
      }
    } catch (e) {
      setState(() {
        isConnected = false;
        isLoading = false;
        statusText = 'Error: $e';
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
          backgroundColor: const Color(0xFF0E1424),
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
          textDirection: lang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
          child: AlertDialog(
            backgroundColor: const Color(0xFF0E1424),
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
                      return InkWell(
                        onTap: () {
                          setState(() => wallpaperIndex = i);
                          setD(() {});
                          _savePrefs();
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            gradient: LinearGradient(colors: w.colors),
                            border: selected ? Border.all(color: const Color(0xFF00B4FF), width: 2.5) : null,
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
            backgroundColor: const Color(0xFF0E1424),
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
              backgroundColor: const Color(0xFF0E1424),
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
                      leading: const Icon(Icons.play_circle_fill, color: Color(0xFF00B4FF)),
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

  Widget _tvCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color accent,
    required VoidCallback onTap,
    bool highlight = false,
  }) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(26),
            child: Container(
              height: 185,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(26),
                gradient: LinearGradient(
                  colors: highlight
                      ? [accent, accent.withOpacity(0.65)]
                      : [const Color(0xFF1A2238).withOpacity(0.92), const Color(0xFF0E1424).withOpacity(0.95)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                border: Border.all(
                  color: highlight ? Colors.white.withOpacity(0.55) : accent.withOpacity(0.45),
                  width: highlight ? 2 : 1.3,
                ),
                boxShadow: [
                  BoxShadow(
                    color: highlight ? accent.withOpacity(0.45) : Colors.black.withOpacity(0.5),
                    blurRadius: highlight ? 24 : 14,
                    offset: const Offset(0, 8),
                  )
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: highlight ? Colors.white.withOpacity(0.22) : accent.withOpacity(0.18),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Icon(icon, size: 38, color: highlight ? Colors.white : accent),
                  ),
                  const SizedBox(height: 14),
                  Text(title,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Colors.white)),
                  const SizedBox(height: 5),
                  Text(subtitle,
                      style: TextStyle(fontSize: 12, color: highlight ? Colors.white70 : Colors.white54)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _toolButton(IconData icon, String label, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          decoration: BoxDecoration(
            color: const Color(0xFF141C30).withOpacity(0.85),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: Colors.white.withOpacity(0.14)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 17, color: const Color(0xFF38C9FF)),
              const SizedBox(width: 7),
              Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.white)),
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
    final timeStr =
        '${_now.hour.toString().padLeft(2, '0')}:${_now.minute.toString().padLeft(2, '0')}';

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
                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(colors: [Color(0xFF00B4FF), Color(0xFF7F00FF)]),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 22),
                            ),
                            const SizedBox(width: 10),
                            const Text(
                              'Speed iptv',
                              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, letterSpacing: 0.6),
                            ),
                          ],
                        ),
                        Text(
                          timeStr,
                          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    InkWell(
                      onTap: _openAddServerDialog,
                      borderRadius: BorderRadius.circular(24),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.48),
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: Colors.white.withOpacity(0.14)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              isConnected ? Icons.check_circle : Icons.cloud_off,
                              size: 16,
                              color: isConnected ? Colors.greenAccent : Colors.orangeAccent,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '${t('playlist')}: ${playlistName.isEmpty ? t('no_server') : playlistName}',
                              style: const TextStyle(fontSize: 13, color: Colors.white),
                            ),
                            if (statusText.isNotEmpty) ...[
                              const SizedBox(width: 10),
                              Text(statusText, style: const TextStyle(fontSize: 11, color: Colors.amber)),
                            ]
                          ],
                        ),
                      ),
                    ),
                    if (isLoading)
                      const Padding(
                        padding: EdgeInsets.only(top: 10),
                        child: LinearProgressIndicator(minHeight: 2, color: Color(0xFF00B4FF)),
                      ),
                    const Spacer(),
                    Row(
                      children: [
                        _tvCard(
                          title: t('live'),
                          subtitle: '${liveList.length} ${t('channels')}',
                          icon: Icons.live_tv_rounded,
                          accent: const Color(0xFF00A8FF),
                          highlight: true,
                          onTap: () => _openCategoryScreen(t('live'), liveCats, liveList),
                        ),
                        _tvCard(
                          title: t('films'),
                          subtitle: '${filmsList.length} ${t('films_c')}',
                          icon: Icons.movie_creation_rounded,
                          accent: const Color(0xFFFF4B5C),
                          onTap: () => _openCategoryScreen(t('films'), vodCats, filmsList, isPoster: true),
                        ),
                        _tvCard(
                          title: t('series'),
                          subtitle: '${seriesList.length} ${t('series_c')}',
                          icon: Icons.video_library_rounded,
                          accent: const Color(0xFF9B51E0),
                          onTap: () => _openCategoryScreen(t('series'), seriesCats, seriesList, isPoster: true),
                        ),
                        _tvCard(
                          title: t('radio'),
                          subtitle: '${radioList.length} ${t('stations')}',
                          icon: Icons.radio_rounded,
                          accent: const Color(0xFF20C997),
                          onTap: () => _openCategoryScreen(t('radio'), [], radioList),
                        ),
                        _tvCard(
                          title: t('favorites'),
                          subtitle: '${favItems.length} ${t('items')}',
                          icon: Icons.star_rounded,
                          accent: const Color(0xFFFFC107),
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
                          _toolButton(Icons.refresh, t('refresh'), () {
                            if (serverUrl.isNotEmpty) _connectXtream();
                            if (m3uUrl.isNotEmpty) _connectM3u();
                          }),
                          _toolButton(Icons.playlist_play, t('servers'), _openAddServerDialog),
                          _toolButton(Icons.search, t('search'), _openSearchDialog),
                          _toolButton(Icons.language, '${t('lang')} (${lang.toUpperCase()})', _cycleLanguage),
                          _toolButton(Icons.palette, t('wallpapers'), _openWallpapersDialog),
                          _toolButton(Icons.settings, t('settings'), _openSettingsDialog),
                        ],
                      ),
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
        backgroundColor: const Color(0xFF0E1424),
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
      backgroundColor: const Color(0xFF05070D),
      appBar: AppBar(
        title: Text('${widget.title} (${filtered.length})'),
        backgroundColor: const Color(0xFF0A0F1F),
      ),
      body: Row(
        children: [
          if (widget.categories.isNotEmpty)
            Container(
              width: 240,
              color: const Color(0xFF0B1120),
              child: ListView(
                children: [
                  ListTile(
                    selected: selectedCatId == 'ALL',
                    selectedTileColor: const Color(0xFF00A8FF).withOpacity(0.22),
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
                      selected: isSel,
                      selectedTileColor: const Color(0xFF00A8FF).withOpacity(0.22),
                      title: Text(c.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              fontSize: 13,
                              color: isSel ? const Color(0xFF38C9FF) : Colors.white)),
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
                          return InkWell(
                            onTap: () => _openItem(item, filtered, i),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(14),
                              child: Stack(
                                fit: StackFit.expand,
                                children: [
                                  item.logo.isNotEmpty
                                      ? Image.network(item.logo,
                                          fit: BoxFit.cover,
                                          errorBuilder: (_, __, ___) =>
                                              Container(color: const Color(0xFF141C30), child: const Icon(Icons.movie, size: 38)))
                                      : Container(color: const Color(0xFF141C30), child: const Icon(Icons.movie, size: 38)),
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
      backgroundColor: const Color(0xFF05070D),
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
                  const Color(0xFF05070D).withOpacity(0.95),
                  const Color(0xFF05070D).withOpacity(0.80),
                  const Color(0xFF05070D).withOpacity(0.98),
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
                                        color: const Color(0xFF141C30),
                                        child: const Icon(Icons.movie, size: 54)))
                                : Container(
                                    color: const Color(0xFF141C30),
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
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: const Color(0xFF00A8FF),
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
        backgroundColor: const Color(0xFF0E1424),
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
                    color: isSelected ? const Color(0xFF00B4FF) : Colors.white70,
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
        backgroundColor: const Color(0xFF0E1424),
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
                  color: isSelected ? const Color(0xFF00B4FF) : Colors.white70,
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
