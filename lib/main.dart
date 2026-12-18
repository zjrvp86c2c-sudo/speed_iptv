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

class SpeedIptvApp extends StatelessWidget {
  const SpeedIptvApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Speed iptv',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0A0D18),
        colorScheme: const ColorScheme.dark(primary: Color(0xFF00B4FF)),
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: HomeScreen(),
      ),
    );
  }
}

class IptvItem {
  final String id;
  final String name;
  final String url;
  final String logo;
  final String category; // live, film, series

  IptvItem({
    required this.id,
    required this.name,
    required this.url,
    required this.logo,
    required this.category,
  });
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String serverUrl = '';
  String username = '';
  String password = '';
  String m3uUrl = '';
  bool isLoading = false;
  String statusMessage = 'أضف سيرفر Xtream Codes أو رابط M3U للبدء';

  List<IptvItem> liveList = [];
  List<IptvItem> filmsList = [];
  List<IptvItem> seriesList = [];
  Set<String> favorites = {};
  Set<String> lockedIds = {};
  Set<String> hiddenIds = {};

  double brightness = 1.0;
  double contrast = 1.0;

  @override
  void initState() {
    super.initState();
    _loadSavedData();
  }

  Future<void> _loadSavedData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      serverUrl = prefs.getString('serverUrl') ?? '';
      username = prefs.getString('username') ?? '';
      password = prefs.getString('password') ?? '';
      m3uUrl = prefs.getString('m3uUrl') ?? '';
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

  Future<void> _saveFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('favorites', favorites.toList());
  }

  // الاتصال الحقيقي بسيرفر Xtream Codes
  Future<void> _connectXtream() async {
    setState(() {
      isLoading = true;
      statusMessage = 'جاري الاتصال بسيرفر Xtream Codes...';
    });

    try {
      final base = serverUrl.endsWith('/')
          ? serverUrl.substring(0, serverUrl.length - 1)
          : serverUrl;

      // 1. جلب القنوات المباشرة
      final liveRes = await http.get(Uri.parse(
          '$base/player_api.php?username=$username&password=$password&action=get_live_streams'));
      if (liveRes.statusCode == 200) {
        final data = jsonDecode(liveRes.body) as List;
        liveList = data.map((e) {
          final id = e['stream_id'].toString();
          return IptvItem(
            id: 'live_$id',
            name: e['name'] ?? 'قناة',
            url: '$base/live/$username/$password/$id.ts',
            logo: e['stream_icon'] ?? '',
            category: 'live',
          );
        }).toList();
      }

      // 2. جلب الأفلام
      final vodRes = await http.get(Uri.parse(
          '$base/player_api.php?username=$username&password=$password&action=get_vod_streams'));
      if (vodRes.statusCode == 200) {
        final data = jsonDecode(vodRes.body) as List;
        filmsList = data.map((e) {
          final id = e['stream_id'].toString();
          final ext = e['container_extension'] ?? 'mp4';
          return IptvItem(
            id: 'film_$id',
            name: e['name'] ?? 'فيلم',
            url: '$base/movie/$username/$password/$id.$ext',
            logo: e['stream_icon'] ?? '',
            category: 'film',
          );
        }).toList();
      }

      // 3. جلب المسلسلات
      final serRes = await http.get(Uri.parse(
          '$base/player_api.php?username=$username&password=$password&action=get_series'));
      if (serRes.statusCode == 200) {
        final data = jsonDecode(serRes.body) as List;
        seriesList = data.map((e) {
          final id = e['series_id'].toString();
          return IptvItem(
            id: 'series_$id',
            name: e['name'] ?? 'مسلسل',
            url: '', // يتم جلب الحلقات عند الفتح
            logo: e['cover'] ?? '',
            category: 'series',
          );
        }).toList();
      }

      setState(() {
        isLoading = false;
        statusMessage =
            'متصل ✅ | ${liveList.length} قناة | ${filmsList.length} فيلم | ${seriesList.length} مسلسل';
      });
    } catch (e) {
      setState(() {
        isLoading = false;
        statusMessage = 'خطأ في الاتصال بالسيرفر: $e';
      });
    }
  }

  // الاتصال الحقيقي برابط M3U
  Future<void> _connectM3u() async {
    setState(() {
      isLoading = true;
      statusMessage = 'جاري تحميل قائمة M3U...';
    });
    try {
      final res = await http.get(Uri.parse(m3uUrl));
      if (res.statusCode == 200) {
        final lines = const LineSplitter().convert(res.body);
        final List<IptvItem> parsed = [];
        String currentName = '';
        String currentLogo = '';
        int counter = 0;

        for (final line in lines) {
          if (line.startsWith('#EXTINF')) {
            final comma = line.lastIndexOf(',');
            currentName = comma != -1 ? line.substring(comma + 1).trim() : 'Channel $counter';
            final logoMatch = RegExp(r'tvg-logo="([^"]*)"').firstMatch(line);
            currentLogo = logoMatch?.group(1) ?? '';
          } else if (line.startsWith('http')) {
            parsed.add(IptvItem(
              id: 'm3u_${counter++}',
              name: currentName,
              url: line.trim(),
              logo: currentLogo,
              category: 'live',
            ));
          }
        }
        setState(() {
          liveList = parsed;
          isLoading = false;
          statusMessage = 'تم تحميل ${liveList.length} قناة من M3U ✅';
        });
      }
    } catch (e) {
      setState(() {
        isLoading = false;
        statusMessage = 'خطأ في تحميل M3U: $e';
      });
    }
  }

  void _openAddServerDialog() {
    final urlCtrl = TextEditingController(text: serverUrl);
    final userCtrl = TextEditingController(text: username);
    final passCtrl = TextEditingController(text: password);
    final m3uCtrl = TextEditingController(text: m3uUrl);

    showDialog(
      context: context,
      builder: (_) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          backgroundColor: const Color(0xFF141A2E),
          title: const Text('إضافة مستخدم / سيرفر'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: urlCtrl,
                  decoration: const InputDecoration(
                      labelText: 'رابط السيرفر (http://example.com:8080)'),
                ),
                TextField(
                  controller: userCtrl,
                  decoration: const InputDecoration(labelText: 'اسم المستخدم (Username)'),
                ),
                TextField(
                  controller: passCtrl,
                  obscureText: true,
                  decoration: const InputDecoration(labelText: 'كلمة المرور (Password)'),
                ),
                const Divider(height: 28),
                TextField(
                  controller: m3uCtrl,
                  decoration: const InputDecoration(labelText: 'أو رابط M3U مباشر'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('إلغاء'),
            ),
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
              child: const Text('حفظ واتصال'),
            ),
          ],
        ),
      ),
    );
  }

  void _openCategory(String title, List<IptvItem> items, {bool isPosterGrid = false}) {
    final visible = items.where((e) => !hiddenIds.contains(e.id)).toList();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Directionality(
          textDirection: TextDirection.rtl,
          child: CategoryScreen(
            title: title,
            items: visible,
            isPosterGrid: isPosterGrid,
            favorites: favorites,
            lockedIds: lockedIds,
            onToggleFavorite: (id) {
              setState(() {
                if (favorites.contains(id)) {
                  favorites.remove(id);
                } else {
                  favorites.add(id);
                }
              });
              _saveFavorites();
            },
          ),
        ),
      ),
    );
  }

  Widget _appleTvCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required List<Color> colors,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(28),
          child: Container(
            height: 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28),
              gradient: LinearGradient(
                colors: colors,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: colors.first.withOpacity(0.4),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                )
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 54, color: Colors.white),
                const SizedBox(height: 12),
                Text(title,
                    style: const TextStyle(
                        fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text(subtitle,
                    style: const TextStyle(fontSize: 13, color: Colors.white70)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final favItems = [...liveList, ...filmsList, ...seriesList]
        .where((e) => favorites.contains(e.id))
        .toList();

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0A1633), Color(0xFF1A0F3B), Color(0xFF091D2A)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // الشريط العلوي
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Speed iptv',
                        style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF38C9FF))),
                    ElevatedButton.icon(
                      onPressed: _openAddServerDialog,
                      icon: const Icon(Icons.person_add),
                      label: const Text('إضافة سيرفر'),
                    ),
                  ],
                ),
              ),
              Text(statusMessage,
                  style: const TextStyle(color: Colors.white70, fontSize: 14)),
              if (isLoading)
                const Padding(
                  padding: EdgeInsets.all(12),
                  child: CircularProgressIndicator(),
                ),
              const Spacer(),
              // بطاقات Apple TV الرئيسية
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    _appleTvCard(
                      title: 'البث المباشر',
                      subtitle: '${liveList.length} قناة',
                      icon: Icons.live_tv,
                      colors: [const Color(0xFF00B4FF), const Color(0xFF0052D4)],
                      onTap: () => _openCategory('البث المباشر', liveList),
                    ),
                    _appleTvCard(
                      title: 'الأفلام',
                      subtitle: '${filmsList.length} فيلم',
                      icon: Icons.movie,
                      colors: [const Color(0xFFFF416C), const Color(0xFFFF4B2B)],
                      onTap: () => _openCategory('الأفلام', filmsList, isPosterGrid: true),
                    ),
                    _appleTvCard(
                      title: 'المسلسلات',
                      subtitle: '${seriesList.length} مسلسل',
                      icon: Icons.video_library,
                      colors: [const Color(0xFF8E2DE2), const Color(0xFF4A00E0)],
                      onTap: () => _openCategory('المسلسلات', seriesList, isPosterGrid: true),
                    ),
                    _appleTvCard(
                      title: 'المفضلة',
                      subtitle: '${favItems.length} عنصر',
                      icon: Icons.star,
                      colors: [const Color(0xFFF7971E), const Color(0xFFFFD200)],
                      onTap: () => _openCategory('المفضلة', favItems),
                    ),
                  ],
                ),
              ),
              const Spacer(),
            ],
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
  final Function(String) onToggleFavorite;

  const CategoryScreen({
    super.key,
    required this.title,
    required this.items,
    required this.isPosterGrid,
    required this.favorites,
    required this.lockedIds,
    required this.onToggleFavorite,
  });

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  void _playItem(IptvItem item) {
    if (item.url.isEmpty) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PlayerScreen(title: item.name, url: item.url),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: widget.isPosterGrid
          // شبكة بوسترات الأفلام والمسلسلات (2:3)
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
                return InkWell(
                  onTap: () => _playItem(item),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        item.logo.isNotEmpty
                            ? Image.network(item.logo,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) =>
                                    Container(color: Colors.blueGrey.shade900))
                            : Container(color: Colors.blueGrey.shade900),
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
                                style: const TextStyle(fontSize: 12)),
                          ),
                        ),
                        Positioned(
                          top: 6,
                          left: 6,
                          child: IconButton(
                            icon: Icon(
                              isFav ? Icons.star : Icons.star_border,
                              color: Colors.amber,
                            ),
                            onPressed: () {
                              widget.onToggleFavorite(item.id);
                              setState(() {});
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            )
          // قائمة القنوات المباشرة
          : ListView.builder(
              itemCount: widget.items.length,
              itemBuilder: (_, i) {
                final item = widget.items[i];
                final isFav = widget.favorites.contains(item.id);
                return ListTile(
                  leading: item.logo.isNotEmpty
                      ? Image.network(item.logo,
                          width: 44,
                          height: 44,
                          errorBuilder: (_, __, ___) => const Icon(Icons.tv))
                      : const Icon(Icons.tv),
                  title: Text(item.name),
                  trailing: IconButton(
                    icon: Icon(isFav ? Icons.star : Icons.star_border,
                        color: Colors.amber),
                    onPressed: () {
                      widget.onToggleFavorite(item.id);
                      setState(() {});
                    },
                  ),
                  onTap: () => _playItem(item),
                );
              },
            ),
    );
  }
}

class PlayerScreen extends StatefulWidget {
  final String title;
  final String url;

  const PlayerScreen({super.key, required this.title, required this.url});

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
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Colors.black54,
      ),
      body: Center(
        child: Video(controller: controller),
      ),
    );
  }
}
