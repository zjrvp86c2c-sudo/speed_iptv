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
    'enter_pin': 'أدخل رمز الحماية (PIN)',
    'wrong_pin': 'الرمز غير صحيح!',
    'change_pin': 'تغيير رمز الحماية (PIN)',
    'new_pin': 'أدخل الرمز الجديد (4 أرقام)',
    'pin_changed': 'تم تغيير الرمز بنجاح',
    'empty': 'لا توجد عناصر في هذه الباقة',
    'all_cat': 'الكل',
    'search_hint': 'ابحث عن قناة، فيلم، مسلسل...',
    'reset_all': 'إلغاء القفل والإخفاء للكل',
    'speed_test': 'اختبار سرعة الإنترنت',
    'testing': 'جاري القياس...',
    'locked_list': 'القنوات المقفلة',
    'hidden_list': 'القنوات المخفية',
    'restore': 'إظهار',
    'unlock': 'فتح القفل',
    'no_items': 'القائمة فارغة',
    'watch_movie': 'تشغيل الفيلم',
    'no_plot': 'لا توجد نبذة متوفرة لهذا الفيلم من السيرفر.',
    'cast': 'الممثلين',
    'subtitles': 'اختيار الترجمة (Subtitles)',
    'sub_off': 'إيقاف الترجمة (Off)',
    'audio': 'لغة الصوت (Audio)',
    'no_tracks': 'لا توجد مسارات إضافية متوفرة',
    'press_back_again': 'اضغط رجوع مرة أخرى للخروج',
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
    'enter_pin': 'Enter Parental PIN',
    'wrong_pin': 'Wrong PIN!',
    'change_pin': 'Change Parental PIN',
    'new_pin': 'Enter new 4-digit PIN',
    'pin_changed': 'PIN updated successfully',
    'empty': 'No items in this category',
    'all_cat': 'All',
    'search_hint': 'Search channels, films, series...',
    'reset_all': 'Unlock & Unhide All',
    'speed_test': 'Internet Speed Test',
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
    'enter_pin': 'Voer ouderlijke PIN in',
    'wrong_pin': 'Verkeerde PIN!',
    'change_pin': 'Ouderlijke PIN wijzigen',
    'new_pin': 'Nieuwe 4-cijferige PIN',
    'pin_changed': 'PIN succesvol gewijzigd',
    'empty': 'Geen items in deze groep',
    'all_cat': 'Alles',
    'search_hint': 'Zoek zenders, films, series...',
    'reset_all': 'Alles ontgrendelen',
    'speed_test': 'Internetsnelheid testen',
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
    'enter_pin': 'Ebeveyn PIN kodunu girin',
    'wrong_pin': 'Hatalı PIN!',
    'change_pin': 'PIN Kodunu Değiştir',
    'new_pin': 'Yeni 4 haneli PIN',
    'pin_changed': 'PIN başarıyla değiştirildi',
    'empty': 'Bu kategoride içerik yok',
    'all_cat': 'Tümü',
    'search_hint': 'Kanal, film, dizi ara...',
    'reset_all': 'Tüm Kilitleri Kaldır',
    'speed_test': 'İnternet Hız Testi',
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

  Map<String, dynamic> toJson() => {'id': id, 'name': name};
  factory IptvCategory.fromJson(Map<String, dynamic> j) =>
      IptvCategory(id: j['id'].toString(), name: j['name'].toString());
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

  Map<String, dynamic> toJson() => {
        'id': id,
        'streamId': streamId,
        'name': name,
        'url': url,
        'logo': logo,
        'category': category,
        'categoryId': categoryId,
      };
  factory IptvItem.fromJson(Map<String, dynamic> j) => IptvItem(
        id: j['id'].toString(),
        streamId: (j['streamId'] ?? '').toString(),
        name: j['name'].toString(),
        url: (j['url'] ?? '').toString(),
        logo: (j['logo'] ?? '').toString(),
        category: j['category'].toString(),
        categoryId: j['categoryId'].toString(),
      );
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
          scale: _isFocused ? 1.05 : 1.0,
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
                      }, bg: Colors.redAccent.withOpacity(0.45)),
                      const SizedBox(width: 8),
                      keyBtn('0', () => addDigit('0')),
                      const SizedBox(width: 8),
                      keyBtn('OK', () {
                        if (entered.length == 4) {
                          Navigator.pop(c, entered);
                        }
                      }, bg: Colors.green.withOpacity(0.65)),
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
                child: const Text('Cancel'),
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

  String serverUrl = '';
  String username = '';
  String password = '';
  String m3uUrl = '';
  String playlistName = '';
  String expDate = 'Dec 31, 2027';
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

  @override
  void initState() {
    super.initState();
    _clockTimer = Timer.periodic(const Duration(seconds: 15), (_) {
      if (mounted) setState(() => _now = DateTime.now());
    });
    _loadPrefsAndCacheOnly();
  }

  @override
  void dispose() {
    _clockTimer.cancel();
    super.dispose();
  }

  Future<bool> _verifyPin() async {
    final entered = await showTvPinPadDialog(context, title: t('enter_pin'));
    if (entered == null) return false;
    if (entered == pinCode) return true;
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(t('wrong_pin')), backgroundColor: Colors.redAccent),
      );
    }
    return false;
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

  Future<void> _loadPrefsAndCacheOnly() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      lang = prefs.getString('lang') ?? 'ar';
      wallpaperIndex = prefs.getInt('wallpaperIndex') ?? 0;
      bgDim = prefs.getDouble('bgDim') ?? 0.05;
      brightness = prefs.getDouble('brightness') ?? 1.0;
      contrast = prefs.getDouble('contrast') ?? 1.0;
      saturation = prefs.getDouble('saturation') ?? 1.0;
      pinCode = prefs.getString('pinCode') ?? '0000';
      serverUrl = prefs.getString('serverUrl') ?? '';
      username = prefs.getString('username') ?? '';
      password = prefs.getString('password') ?? '';
      m3uUrl = prefs.getString('m3uUrl') ?? '';
      playlistName = prefs.getString('playlistName') ?? '';
      favorites = (prefs.getStringList('favorites') ?? []).toSet();
      lockedIds = (prefs.getStringList('lockedIds') ?? []).toSet();
      hiddenIds = (prefs.getStringList('hiddenIds') ?? []).toSet();

      try {
        final lc = prefs.getString('cache_liveCats');
        if (lc != null) liveCats = (jsonDecode(lc) as List).map((e) => IptvCategory.fromJson(e)).toList();
        final vc = prefs.getString('cache_vodCats');
        if (vc != null) vodCats = (jsonDecode(vc) as List).map((e) => IptvCategory.fromJson(e)).toList();
        final sc = prefs.getString('cache_seriesCats');
        if (sc != null) seriesCats = (jsonDecode(sc) as List).map((e) => IptvCategory.fromJson(e)).toList();

        final ll = prefs.getString('cache_liveList');
        if (ll != null) liveList = (jsonDecode(ll) as List).map((e) => IptvItem.fromJson(e)).toList();
        final rl = prefs.getString('cache_radioList');
        if (rl != null) radioList = (jsonDecode(rl) as List).map((e) => IptvItem.fromJson(e)).toList();
        final fl = prefs.getString('cache_filmsList');
        if (fl != null) filmsList = (jsonDecode(fl) as List).map((e) => IptvItem.fromJson(e)).toList();
        final sl = prefs.getString('cache_seriesList');
        if (sl != null) seriesList = (jsonDecode(sl) as List).map((e) => IptvItem.fromJson(e)).toList();

        isConnected = liveList.isNotEmpty || filmsList.isNotEmpty || seriesList.isNotEmpty;
      } catch (_) {}
    });
  }

  // حفظ جميع القنوات والأفلام والمسلسلات كاملة بدون حد الـ 3000
  Future<void> _saveCache() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('playlistName', playlistName);
    await prefs.setString('cache_liveCats', jsonEncode(liveCats.map((e) => e.toJson()).toList()));
    await prefs.setString('cache_vodCats', jsonEncode(vodCats.map((e) => e.toJson()).toList()));
    await prefs.setString('cache_seriesCats', jsonEncode(seriesCats.map((e) => e.toJson()).toList()));
    await prefs.setString('cache_liveList', jsonEncode(liveList.map((e) => e.toJson()).toList()));
    await prefs.setString('cache_radioList', jsonEncode(radioList.map((e) => e.toJson()).toList()));
    await prefs.setString('cache_filmsList', jsonEncode(filmsList.map((e) => e.toJson()).toList()));
    await prefs.setString('cache_seriesList', jsonEncode(seriesList.map((e) => e.toJson()).toList()));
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
      await _saveCache();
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
        await _saveCache();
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

    Future<void> editFieldDialog(String title, TextEditingController ctrl, {bool isPass = false}) async {
      final tempCtrl = TextEditingController(text: ctrl.text);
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
              setR(() {});
            },
            builder: (isFocused) => Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: isFocused ? const Color(0xFF22A7F0).withOpacity(0.28) : Colors.white.withOpacity(0.06),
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
              onTap: () => Navigator.pop(ctx),
              builder: (isF) => Container(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                decoration: BoxDecoration(
                  color: isF ? Colors.white24 : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: isF ? Colors.white : Colors.transparent),
                ),
                child: Text(t('cancel')),
              ),
            ),
            TvFocusable(
              borderRadius: BorderRadius.circular(12),
              onTap: () async {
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

  void _openSettingsDialog() {
    String speedResult = '';
    bool isTestingSpeed = false;

    void openManageList(String title, Set<String> targetSet, String actionLabel, {bool requirePin = false}) {
      final all = [...liveList, ...filmsList, ...seriesList, ...radioList];
      showDialog(
        context: context,
        builder: (c2) => StatefulBuilder(
          builder: (ctx2, setM) {
            final ids = targetSet.toList();
            return Directionality(
              textDirection: lang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
              child: AlertDialog(
                backgroundColor: const Color(0xFF141826),
                title: Text('$title (${ids.length})'),
                content: SizedBox(
                  width: 420,
                  height: 300,
                  child: ids.isEmpty
                      ? Center(child: Text(t('no_items')))
                      : ListView.builder(
                          itemCount: ids.length,
                          itemBuilder: (_, i) {
                            final id = ids[i];
                            final found = all.firstWhere(
                              (e) => e.id == id,
                              orElse: () => IptvItem(id: id, name: id, url: '', logo: '', category: '', categoryId: ''),
                            );
                            return ListTile(
                              title: Text(found.name, maxLines: 1, overflow: TextOverflow.ellipsis),
                              trailing: TvFocusable(
                                borderRadius: BorderRadius.circular(10),
                                onTap: () async {
                                  if (requirePin) {
                                    final ok = await _verifyPin();
                                    if (!ok) return;
                                  }
                                  setState(() => targetSet.remove(id));
                                  _savePrefs();
                                  setM(() {});
                                },
                                builder: (isF) => Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: isF ? Colors.redAccent : Colors.white12,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(actionLabel, style: const TextStyle(fontSize: 12)),
                                ),
                              ),
                            );
                          },
                        ),
                ),
                actions: [
                  TextButton(onPressed: () => Navigator.pop(ctx2), child: const Text('OK')),
                ],
              ),
            );
          },
        ),
      );
    }

    Widget tvStepper(String label, double value, VoidCallback onMinus, VoidCallback onPlus) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Row(
          children: [
            Expanded(child: Text(label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600))),
            TvFocusable(
              borderRadius: BorderRadius.circular(10),
              onTap: onMinus,
              builder: (isF) => Container(
                width: 38,
                height: 36,
                decoration: BoxDecoration(
                  color: isF ? const Color(0xFF22A7F0) : Colors.white12,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: isF ? Colors.white : Colors.transparent, width: 2),
                ),
                child: const Icon(Icons.remove, size: 20),
              ),
            ),
            SizedBox(
              width: 58,
              child: Text(
                '${(value * 100).round()}%',
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF42C2F5)),
              ),
            ),
            TvFocusable(
              borderRadius: BorderRadius.circular(10),
              onTap: onPlus,
              builder: (isF) => Container(
                width: 38,
                height: 36,
                decoration: BoxDecoration(
                  color: isF ? const Color(0xFF22A7F0) : Colors.white12,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: isF ? Colors.white : Colors.transparent, width: 2),
                ),
                child: const Icon(Icons.add, size: 20),
              ),
            ),
          ],
        ),
      );
    }

    Widget tvSettingBtn(IconData icon, String label, VoidCallback onTap, {Color? activeColor}) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: TvFocusable(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          builder: (isF) => Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: isF ? (activeColor ?? const Color(0xFF22A7F0)) : Colors.white.withOpacity(0.08),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: isF ? Colors.white : Colors.white12, width: isF ? 2 : 1),
            ),
            child: Row(
              children: [
                Icon(icon, size: 20, color: Colors.white),
                const SizedBox(width: 12),
                Expanded(child: Text(label, style: const TextStyle(fontWeight: FontWeight.w600))),
              ],
            ),
          ),
        ),
      );
    }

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
              width: 420,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    tvStepper(
                      t('brightness'),
                      brightness,
                      () {
                        setState(() => brightness = (brightness - 0.1).clamp(0.5, 1.5));
                        setD(() {});
                        _savePrefs();
                      },
                      () {
                        setState(() => brightness = (brightness + 0.1).clamp(0.5, 1.5));
                        setD(() {});
                        _savePrefs();
                      },
                    ),
                    tvStepper(
                      t('contrast'),
                      contrast,
                      () {
                        setState(() => contrast = (contrast - 0.1).clamp(0.5, 1.5));
                        setD(() {});
                        _savePrefs();
                      },
                      () {
                        setState(() => contrast = (contrast + 0.1).clamp(0.5, 1.5));
                        setD(() {});
                        _savePrefs();
                      },
                    ),
                    tvStepper(
                      t('saturation'),
                      saturation,
                      () {
                        setState(() => saturation = (saturation - 0.1).clamp(0.0, 2.0));
                        setD(() {});
                        _savePrefs();
                      },
                      () {
                        setState(() => saturation = (saturation + 0.1).clamp(0.0, 2.0));
                        setD(() {});
                        _savePrefs();
                      },
                    ),
                    const Divider(height: 18, color: Colors.white24),
                    tvSettingBtn(
                      Icons.speed,
                      isTestingSpeed
                          ? t('testing')
                          : (speedResult.isEmpty ? t('speed_test') : '${t('speed_test')}: $speedResult'),
                      () async {
                        if (isTestingSpeed) return;
                        setD(() {
                          isTestingSpeed = true;
                          speedResult = '';
                        });
                        try {
                          final sw = Stopwatch()..start();
                          final res = await http.get(Uri.parse('https://speed.cloudflare.com/__down?bytes=2500000'));
                          sw.stop();
                          final secs = sw.elapsedMilliseconds / 1000.0;
                          final mbps = ((res.bodyBytes.length * 8) / 1000000.0) / (secs > 0 ? secs : 0.1);
                          setD(() {
                            speedResult = '${mbps.toStringAsFixed(1)} Mbps';
                            isTestingSpeed = false;
                          });
                        } catch (_) {
                          setD(() {
                            speedResult = 'Error';
                            isTestingSpeed = false;
                          });
                        }
                      },
                      activeColor: Colors.green,
                    ),
                    tvSettingBtn(
                      Icons.pin,
                      t('change_pin'),
                      () async {
                        final ok = await _verifyPin();
                        if (!ok || !mounted) return;
                        final newPin = await showTvPinPadDialog(context, title: t('new_pin'));
                        if (newPin != null && newPin.length == 4) {
                          setState(() => pinCode = newPin);
                          _savePrefs();
                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(t('pin_changed')), backgroundColor: Colors.green),
                            );
                          }
                        }
                      },
                      activeColor: Colors.amber.shade800,
                    ),
                    tvSettingBtn(
                      Icons.lock,
                      '${t('locked_list')} (${lockedIds.length})',
                      () => openManageList(t('locked_list'), lockedIds, t('unlock'), requirePin: true),
                    ),
                    tvSettingBtn(
                      Icons.visibility_off,
                      '${t('hidden_list')} (${hiddenIds.length})',
                      () => openManageList(t('hidden_list'), hiddenIds, t('restore')),
                    ),
                    tvSettingBtn(
                      Icons.lock_open,
                      t('reset_all'),
                      () async {
                        final ok = await _verifyPin();
                        if (!ok) return;
                        setState(() {
                          lockedIds.clear();
                          hiddenIds.clear();
                        });
                        _savePrefs();
                        if (mounted) Navigator.pop(ctx);
                      },
                      activeColor: Colors.redAccent,
                    ),
                  ],
                ),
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
                color: isFocused ? Colors.white : Colors.white.withOpacity(0.18),
                width: isFocused ? 2.5 : 1.0,
              ),
              boxShadow: isFocused
                  ? [BoxShadow(color: focusColors.first.withOpacity(0.70), blurRadius: 18, spreadRadius: 1)]
                  : null,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: isFocused ? Colors.white.withOpacity(0.24) : Colors.white.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(icon, size: 26, color: Colors.white),
                ),
                const SizedBox(height: 12),
                Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 12, color: isFocused ? Colors.white.withOpacity(0.95) : Colors.white70),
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
            color: isFocused ? const Color(0xFF22A7F0) : const Color(0xFF171924).withOpacity(0.85),
            borderRadius: BorderRadius.circular(19),
            border: Border.all(
              color: isFocused ? Colors.white : Colors.white.withOpacity(0.10),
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
        .where((e) => favorites.contains(e.id))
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
                              Text(timeStr,
                                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
                              Text(dateStr, style: const TextStyle(fontSize: 11, color: Colors.white70)),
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
                                Text('Speed iptv OS', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600)),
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
                            color: isFocused ? const Color(0xFF22A7F0) : Colors.black.withOpacity(0.30),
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
                            Text('0 ${t('screens_used')}', style: const TextStyle(fontSize: 11, color: Colors.white70)),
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

// ======================= شاشة الباقات والقنوات =======================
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
    final entered = await showTvPinPadDialog(context, title: widget.t('enter_pin'));
    if (entered == null) return false;
    if (entered == widget.pinCode) return true;
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(widget.t('wrong_pin')), backgroundColor: Colors.redAccent),
      );
    }
    return false;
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
              : (isSel ? const Color(0xFF22A7F0).withOpacity(0.28) : Colors.transparent),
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
            color: isF ? const Color(0xFF22A7F0) : Colors.white.withOpacity(0.08),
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
              width: 245,
              color: const Color(0xFF121520),
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 6),
                children: [
                  _catRow('ALL', widget.t('all_cat'), widget.items.length, auto: true),
                  const Divider(height: 8, color: Colors.white12),
                  ...widget.categories.map((c) {
                    final count = widget.items.where((e) => e.categoryId == c.id).length;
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
                            onTap: () => _openItem(item, filtered, i),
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
                                                child: const Icon(Icons.movie, size: 38)))
                                        : Container(
                                            color: const Color(0xFF1A1E2E),
                                            child: const Icon(Icons.movie, size: 38)),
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
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 3),
                            child: Row(
                              children: [
                                Expanded(
                                  child: TvFocusable(
                                    autofocus: i == 0 && widget.categories.isEmpty,
                                    borderRadius: BorderRadius.circular(12),
                                    onTap: () => _openItem(item, filtered, i),
                                    builder: (isF) => Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                      decoration: BoxDecoration(
                                        color: isF ? const Color(0xFF22A7F0) : Colors.white.withOpacity(0.05),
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
                                                  errorBuilder: (_, __, ___) => const Icon(Icons.tv, size: 28))
                                              : const Icon(Icons.tv, size: 28),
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
                                    setState(() => widget.items.remove(item));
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
            Image.network(widget.item.logo, fit: BoxFit.cover, errorBuilder: (_, __, ___) => const SizedBox()),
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
                                          backgroundColor: Colors.amber.withOpacity(0.2),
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

// ======================= مشغل الفيديو (تبديل القنوات بالريموت + تركيز فوري على الترجمة والصوت + Buffer سريع) =======================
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
  bool isBuffering = true;
  Timer? _hideTimer;
  StreamSubscription<bool>? _bufferSub;
  final FocusNode _subBtnFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    currentIndex = widget.initialIndex;
    player = Player(
      configuration: const PlayerConfiguration(
        bufferSize: 12 * 1024 * 1024, // 12MB متوازن وسريع على Chromecast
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
    setState(() => currentIndex = (currentIndex + 1) % widget.playlist.length);
    _playCurrent();
  }

  void _prevChannel() {
    if (widget.playlist.length <= 1) return;
    setState(() => currentIndex = (currentIndex - 1 + widget.playlist.length) % widget.playlist.length);
    _playCurrent();
  }

  void _showOverlayTemp() {
    _hideTimer?.cancel();
    setState(() => showOverlay = true);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && showOverlay) {
        _subBtnFocus.requestFocus();
      }
    });
    _hideTimer = Timer(const Duration(seconds: 7), () {
      if (mounted) setState(() => showOverlay = false);
    });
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
      ),
    ).then((_) => _showOverlayTemp());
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
      ),
    ).then((_) => _showOverlayTemp());
  }

  Widget _playerBtn(IconData icon, VoidCallback onTap,
      {Color color = Colors.white, FocusNode? focusNode, bool auto = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Focus(
        focusNode: focusNode,
        autofocus: auto,
        onKeyEvent: (node, event) {
          if (event is KeyDownEvent &&
              (event.logicalKey == LogicalKeyboardKey.select ||
                  event.logicalKey == LogicalKeyboardKey.enter ||
                  event.logicalKey == LogicalKeyboardKey.gameButtonA)) {
            onTap();
            return KeyEventResult.handled;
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
                    color: isF ? const Color(0xFF22A7F0) : Colors.white.withOpacity(0.14),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: isF ? Colors.white : Colors.transparent, width: 2.2),
                  ),
                  child: Icon(icon, color: isF ? Colors.white : color, size: 24),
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
    _subBtnFocus.dispose();
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.playlist[currentIndex];
    final b = (widget.brightness - 1.0) * 255.0;
    final c = widget.contrast;

    return Focus(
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
          } else if (!showOverlay &&
              (event.logicalKey == LogicalKeyboardKey.select ||
                  event.logicalKey == LogicalKeyboardKey.enter ||
                  event.logicalKey == LogicalKeyboardKey.arrowLeft ||
                  event.logicalKey == LogicalKeyboardKey.arrowRight)) {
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
              if (isBuffering)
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
                      color: Colors.black.withOpacity(0.84),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: Colors.white24),
                    ),
                    child: Row(
                      children: [
                        if (widget.playlist.length > 1)
                          _playerBtn(Icons.skip_previous, _prevChannel),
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
                                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                              ),
                              if (widget.playlist.length > 1)
                                Text('${currentIndex + 1} / ${widget.playlist.length}',
                                    style: const TextStyle(fontSize: 12, color: Colors.white60)),
                            ],
                          ),
                        ),
                        _playerBtn(Icons.subtitles, _showSubtitleDialog, focusNode: _subBtnFocus, auto: true),
                        _playerBtn(Icons.audiotrack, _showAudioDialog),
                        if (widget.playlist.length > 1)
                          _playerBtn(Icons.skip_next, _nextChannel),
                        _playerBtn(Icons.close, () => Navigator.pop(context), color: Colors.redAccent),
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
