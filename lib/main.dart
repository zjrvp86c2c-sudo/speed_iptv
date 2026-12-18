import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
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
    'active': 'نشط',
    'disconnected': 'غير متصل',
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
    'display': 'تعديل الصورة',
    'brightness': 'السطوع',
    'contrast': 'التباين',
    'saturation': 'التشبع',
    'dim': 'تعتيم الخلفية',
    'lock': 'قفل القنوات',
    'hide': 'إخفاء القنوات',
    'enter_pin': 'أدخل رمز PIN (الافتراضي 0000)',
    'wrong_pin': 'رمز خاطئ!',
    'watch_now': 'مشاهدة الآن',
    'empty': 'لا توجد عناصر هنا بعد',
    'search_hint': 'ابحث عن قناة، فيلم، مسلسل...',
    'reset_all': 'إلغاء القفل والإخفاء للكل',
  },
  'en': {
    'app': 'Speed iptv',
    'playlist': 'Current playlist',
    'no_server': 'No server added',
    'active': 'Active',
    'disconnected': 'Disconnected',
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
    'display': 'Picture Settings',
    'brightness': 'Brightness',
    'contrast': 'Contrast',
    'saturation': 'Saturation',
    'dim': 'Background Dim',
    'lock': 'Parental Lock',
    'hide': 'Hide Channels',
    'enter_pin': 'Enter PIN (Default 0000)',
    'wrong_pin': 'Wrong PIN!',
    'watch_now': 'Watch Now',
    'empty': 'No items available yet',
    'search_hint': 'Search channels, films, series...',
    'reset_all': 'Unlock & Unhide All',
  },
  'nl': {
    'app': 'Speed iptv',
    'playlist': 'Huidige lijst',
    'no_server': 'Geen server',
    'active': 'Actief',
    'disconnected': 'Niet verbonden',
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
    'display': 'Beeldinstellingen',
    'brightness': 'Helderheid',
    'contrast': 'Contrast',
    'saturation': 'Verzadiging',
    'dim': 'Achtergrond Dimmen',
    'lock': 'Kinderslot',
    'hide': 'Zenders Verbergen',
    'enter_pin': 'Voer PIN in (standaard 0000)',
    'wrong_pin': 'Verkeerde PIN!',
    'watch_now': 'Nu Kijken',
    'empty': 'Nog geen items',
    'search_hint': 'Zoek zenders, films, series...',
    'reset_all': 'Alles ontgrendelen',
  },
  'tr': {
    'app': 'Speed iptv',
    'playlist': 'Mevcut liste',
    'no_server': 'Sunucu eklenmedi',
    'active': 'Aktif',
    'disconnected': 'Bağlı değil',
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
    'display': 'Görüntü Ayarları',
    'brightness': 'Parlaklık',
    'contrast': 'Kontrast',
    'saturation': 'Doygunluk',
    'dim': 'Arka Plan Karartma',
    'lock': 'Kanal Kilidi',
    'hide': 'Kanalları Gizle',
    'enter_pin': 'PIN girin (Varsayılan 0000)',
    'wrong_pin': 'Hatalı PIN!',
    'watch_now': 'Şimdi İzle',
    'empty': 'Henüz içerik yok',
    'search_hint': 'Kanal, film, dizi ara...',
    'reset_all': 'Tüm Kilitleri Kaldır',
  },
};

// ======================= الخلفيات الزاهية (Apple TV / macOS) =======================
class AppWallpaper {
  final String name;
  final List<Color> colors;
  const AppWallpaper(this.name, this.colors);
}

const List<AppWallpaper> kWallpapers = [
  AppWallpaper('Midnight TV', [Color(0xFF0A1633), Color(0xFF1A0F3B), Color(0xFF091D2A)]),
  AppWallpaper('macOS Sonoma', [Color(0xFF1D4E89), Color(0xFF00B2CA), Color(0xFF7DCFB6)]),
  AppWallpaper('macOS Sequoia', [Color(0xFFFF5F6D), Color(0xFF8E2DE2), Color(0xFF4A00E0)]),
  AppWallpaper('iPhone Aurora', [Color(0xFF00C6FF), Color(0xFF0072FF), Color(0xFF7F00FF)]),
  AppWallpaper('Sunset Mojave', [Color(0xFFFA709A), Color(0xFFFEE140), Color(0xFFFF4E50)]),
  AppWallpaper('Neon Berry', [Color(0xFFFC00FF), Color(0xFF00DBDE), Color(0xFF1A0033)]),
  AppWallpaper('Deep Ocean', [Color(0xFF0F2027), Color(0xFF203A43), Color(0xFF2C5364)]),
  AppWallpaper('Emerald Sky', [Color(0xFF11998E), Color(0xFF38EF7D), Color(0xFF05386B)]),
];

class IptvItem {
  final String id;
  final String name;
  final String url;
  final String logo;
  final String category; // live, film, series, radio

  IptvItem({
    required this.id,
    required this.name,
    required this.url,
    required this.logo,
    required this.category,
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
        scaffoldBackgroundColor: const Color(0xFF090D18),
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

  Future<void> _connectXtream() async {
    setState(() {
      isLoading = true;
      statusText = '...';
    });
    try {
      final base = serverUrl.endsWith('/')
          ? serverUrl.substring(0, serverUrl.length - 1)
          : serverUrl;

      final liveRes = await http.get(Uri.parse(
          '$base/player_api.php?username=$username&password=$password&action=get_live_streams'));
      if (liveRes.statusCode == 200) {
        final data = jsonDecode(liveRes.body) as List;
        final List<IptvItem> l = [];
        final List<IptvItem> r = [];
        for (final e in data) {
          final id = e['stream_id'].toString();
          final type = (e['stream_type'] ?? '').toString().toLowerCase();
          final item = IptvItem(
            id: 'live_$id',
            name: e['name'] ?? 'Channel',
            url: '$base/live/$username/$password/$id.ts',
            logo: e['stream_icon'] ?? '',
            category: type.contains('radio') ? 'radio' : 'live',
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
            name: e['name'] ?? 'Film',
            url: '$base/movie/$username/$password/$id.$ext',
            logo: e['stream_icon'] ?? '',
            category: 'film',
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
            name: e['name'] ?? 'Series',
            url: '',
            logo: e['cover'] ?? '',
            category: 'series',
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
        String currentName = '';
        String currentLogo = '';
        int c = 0;
        for (final line in lines) {
          if (line.startsWith('#EXTINF')) {
            final comma = line.lastIndexOf(',');
            currentName = comma != -1 ? line.substring(comma + 1).trim() : 'Channel $c';
            final logoMatch = RegExp(r'tvg-logo="([^"]*)"').firstMatch(line);
            currentLogo = logoMatch?.group(1) ?? '';
          } else if (line.startsWith('http')) {
            parsed.add(IptvItem(
              id: 'm3u_${c++}',
              name: currentName,
              url: line.trim(),
              logo: currentLogo,
              category: 'live',
            ));
          }
        }
        setState(() {
          liveList = parsed;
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
          backgroundColor: const Color(0xFF12182B),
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
            backgroundColor: const Color(0xFF12182B),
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
                            border: selected ? Border.all(color: Colors.white, width: 2.5) : null,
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
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('OK')),
            ],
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
            backgroundColor: const Color(0xFF12182B),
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
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('OK')),
            ],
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
              ? all.take(20).toList()
              : all.where((e) => e.name.toLowerCase().contains(query.toLowerCase())).toList();
          return Directionality(
            textDirection: lang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
            child: AlertDialog(
              backgroundColor: const Color(0xFF12182B),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
              title: TextField(
                autofocus: true,
                decoration: InputDecoration(hintText: t('search_hint'), prefixIcon: const Icon(Icons.search)),
                onChanged: (v) => setD(() => query = v),
              ),
              content: SizedBox(
                width: 400,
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
                        if (item.url.isNotEmpty) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => PlayerScreen(
                                title: item.name,
                                url: item.url,
                                brightness: brightness,
                                contrast: contrast,
                                saturation: saturation,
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

  void _openCategory(String title, List<IptvItem> items, {bool isPoster = false}) {
    final visible = items.where((e) => !hiddenIds.contains(e.id)).toList();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Directionality(
          textDirection: lang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
          child: CategoryScreen(
            title: title,
            items: visible,
            isPosterGrid: isPoster,
            favorites: favorites,
            lockedIds: lockedIds,
            pinCode: pinCode,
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
    required List<Color> gradient,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(28),
            child: Container(
              height: 175,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                gradient: LinearGradient(
                  colors: gradient,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                border: Border.all(color: Colors.white.withOpacity(0.28), width: 1.5),
                boxShadow: [
                  BoxShadow(
                    color: gradient.first.withOpacity(0.45),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  )
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Icon(icon, size: 38, color: Colors.white),
                  ),
                  const SizedBox(height: 12),
                  Text(title,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                  const SizedBox(height: 4),
                  Text(subtitle,
                      style: const TextStyle(fontSize: 12, color: Colors.white70)),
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
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.12),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withOpacity(0.18)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 17, color: Colors.white),
              const SizedBox(width: 6),
              Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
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
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                child: Column(
                  children: [
                    // الساعة في الأعلى
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: const Color(0xFF00B4FF).withOpacity(0.25),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(Icons.play_arrow_rounded, color: Color(0xFF38C9FF), size: 22),
                            ),
                            const SizedBox(width: 10),
                            const Text(
                              'Speed iptv',
                              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, letterSpacing: 0.6),
                            ),
                          ],
                        ),
                        Text(
                          timeStr,
                          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    // شريط حالة السيرفر
                    InkWell(
                      onTap: _openAddServerDialog,
                      borderRadius: BorderRadius.circular(24),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 7),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.35),
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: Colors.white.withOpacity(0.18)),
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
                              style: const TextStyle(fontSize: 13),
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
                        child: LinearProgressIndicator(minHeight: 2),
                      ),
                    const Spacer(),
                    // 5 بطاقات زجاجية على ستايل Apple TV
                    Row(
                      children: [
                        _tvCard(
                          title: t('live'),
                          subtitle: '${liveList.length} ${t('channels')}',
                          icon: Icons.live_tv_rounded,
                          gradient: const [Color(0xFF00B4FF), Color(0xFF0052D4)],
                          onTap: () => _openCategory(t('live'), liveList),
                        ),
                        _tvCard(
                          title: t('films'),
                          subtitle: '${filmsList.length} ${t('films_c')}',
                          icon: Icons.movie_creation_rounded,
                          gradient: const [Color(0xFFFF416C), Color(0xFFFF4B2B)],
                          onTap: () => _openCategory(t('films'), filmsList, isPoster: true),
                        ),
                        _tvCard(
                          title: t('series'),
                          subtitle: '${seriesList.length} ${t('series_c')}',
                          icon: Icons.video_library_rounded,
                          gradient: const [Color(0xFF8E2DE2), Color(0xFF4A00E0)],
                          onTap: () => _openCategory(t('series'), seriesList, isPoster: true),
                        ),
                        _tvCard(
                          title: t('radio'),
                          subtitle: '${radioList.length} ${t('stations')}',
                          icon: Icons.radio_rounded,
                          gradient: const [Color(0xFF11998E), Color(0xFF0F766E)],
                          onTap: () => _openCategory(t('radio'), radioList),
                        ),
                        _tvCard(
                          title: t('favorites'),
                          subtitle: '${favItems.length} ${t('items')}',
                          icon: Icons.star_rounded,
                          gradient: const [Color(0xFFF7971E), Color(0xFFFFD200)],
                          onTap: () => _openCategory(t('favorites'), favItems),
                        ),
                      ],
                    ),
                    const Spacer(),
                    // الشريط السفلي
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

class CategoryScreen extends StatefulWidget {
  final String title;
  final List<IptvItem> items;
  final bool isPosterGrid;
  final Set<String> favorites;
  final Set<String> lockedIds;
  final String pinCode;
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
    required this.items,
    required this.isPosterGrid,
    required this.favorites,
    required this.lockedIds,
    required this.pinCode,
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
  Future<bool> _verifyPin() async {
    final ctrl = TextEditingController();
    bool ok = false;
    await showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF12182B),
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

  Future<void> _openItem(IptvItem item) async {
    if (widget.lockedIds.contains(item.id)) {
      final ok = await _verifyPin();
      if (!ok) return;
    }
    if (item.url.isEmpty) return;
    if (!mounted) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PlayerScreen(
          title: item.name,
          url: item.url,
          brightness: widget.brightness,
          contrast: widget.contrast,
          saturation: widget.saturation,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0D18),
      appBar: AppBar(title: Text(widget.title), backgroundColor: Colors.black54),
      body: widget.items.isEmpty
          ? Center(child: Text(widget.t('empty'), style: const TextStyle(color: Colors.white60)))
          : widget.isPosterGrid
              ? GridView.builder(
                  padding: const EdgeInsets.all(16),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 5,
                    childAspectRatio: 0.66,
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 14,
                  ),
                  itemCount: widget.items.length,
                  itemBuilder: (_, i) {
                    final item = widget.items[i];
                    final isFav = widget.favorites.contains(item.id);
                    final isLocked = widget.lockedIds.contains(item.id);
                    return InkWell(
                      onTap: () => _openItem(item),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            item.logo.isNotEmpty
                                ? Image.network(item.logo,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, __, ___) =>
                                        Container(color: Colors.blueGrey.shade900, child: const Icon(Icons.movie, size: 42)))
                                : Container(color: Colors.blueGrey.shade900, child: const Icon(Icons.movie, size: 42)),
                            Positioned(
                              bottom: 0,
                              left: 0,
                              right: 0,
                              child: Container(
                                padding: const EdgeInsets.all(8),
                                color: Colors.black87,
                                child: Text(item.name,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                              ),
                            ),
                            Positioned(
                              top: 4,
                              right: 4,
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    icon: Icon(isFav ? Icons.star : Icons.star_border, color: Colors.amber, size: 20),
                                    onPressed: () {
                                      widget.onToggleFavorite(item.id);
                                      setState(() {});
                                    },
                                  ),
                                  IconButton(
                                    icon: Icon(isLocked ? Icons.lock : Icons.lock_open,
                                        color: isLocked ? Colors.redAccent : Colors.white70, size: 18),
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
                  itemCount: widget.items.length,
                  itemBuilder: (_, i) {
                    final item = widget.items[i];
                    final isFav = widget.favorites.contains(item.id);
                    final isLocked = widget.lockedIds.contains(item.id);
                    return ListTile(
                      leading: item.logo.isNotEmpty
                          ? Image.network(item.logo,
                              width: 44,
                              height: 44,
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
                              setState(() => widget.items.removeAt(i));
                            },
                          ),
                        ],
                      ),
                      onTap: () => _openItem(item),
                    );
                  },
                ),
    );
  }
}

class PlayerScreen extends StatefulWidget {
  final String title;
  final String url;
  final double brightness;
  final double contrast;
  final double saturation;

  const PlayerScreen({
    super.key,
    required this.title,
    required this.url,
    required this.brightness,
    required this.contrast,
    required this.saturation,
  });

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  late final Player player;
  late final VideoController controller;

  @override
  void initState() {
    super.initState();
    player = Player();
    controller = VideoController(player);
    player.open(Media(widget.url));
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final b = (widget.brightness - 1.0) * 255.0;
    final c = widget.contrast;
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: Text(widget.title), backgroundColor: Colors.black54),
      body: Center(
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
    );
  }
}
