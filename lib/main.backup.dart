import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/services.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
    systemNavigationBarColor: MusaColors.sky,
    systemNavigationBarIconBrightness: Brightness.dark,
  ));
  runApp(const MusaApp());
}

enum FeatureType { mengenal, transaksi, mintaUang }

// Palet warna utama MUSA: cerah, lembut, dan tetap punya kontras yang jelas.
class MusaColors {
  static const sky = Color(0xFFEFF9FF);
  static const skyDeep = Color(0xFFD9F1FF);
  static const blue = Color(0xFF43A9DF);
  static const blueDeep = Color(0xFF24769F);
  static const navy = Color(0xFF204E65);
  static const textSoft = Color(0xFF5C7B8B);
  static const white = Color(0xFFFFFFFF);
  static const mint = Color(0xFFDFF8EF);
  static const mintDeep = Color(0xFF4CAF91);
  static const yellow = Color(0xFFFFF3C9);
  static const yellowDeep = Color(0xFFE6AD35);
  static const lilac = Color(0xFFEDE8FF);
  static const lilacDeep = Color(0xFF8A7BDE);
  static const line = Color(0xFFDCECF4);
}

class MusaApp extends StatelessWidget {
  const MusaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MUSA',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Fredoka',
        scaffoldBackgroundColor: MusaColors.sky,
        colorScheme: ColorScheme.fromSeed(
          seedColor: MusaColors.blue,
          primary: MusaColors.blue,
          surface: MusaColors.white,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: MusaColors.sky,
          foregroundColor: MusaColors.navy,
          elevation: 0,
          centerTitle: true,
          surfaceTintColor: Colors.transparent,
          titleTextStyle: TextStyle(
            fontFamily: 'Fredoka',
            fontSize: 21,
            fontWeight: FontWeight.w700,
            color: MusaColors.navy,
          ),
        ),
        splashFactory: InkSparkle.splashFactory,
      ),
      home: const HomeScreen(),
    );
  }
}

// Dekorasi latar yang sangat ringan agar layar terasa ceria tanpa ramai.
class SoftBackdrop extends StatelessWidget {
  final Widget child;
  const SoftBackdrop({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: -52,
          right: -42,
          child: _bubble(150, MusaColors.skyDeep.withValues(alpha: 0.55)),
        ),
        Positioned(
          bottom: 80,
          left: -50,
          child: _bubble(120, MusaColors.mint.withValues(alpha: 0.58)),
        ),
        Positioned.fill(child: child),
      ],
    );
  }

  Widget _bubble(double size, Color color) => IgnorePointer(
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
      );
}

class MusaAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final Color? backgroundColor;
  const MusaAppBar({super.key, required this.title, this.backgroundColor});

  @override
  Size get preferredSize => const Size.fromHeight(62);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor ?? MusaColors.sky,
      scrolledUnderElevation: 0,
      leadingWidth: 64,
      leading: Padding(
        padding: const EdgeInsets.only(left: 12),
        child: IconButton.filledTonal(
          tooltip: 'Kembali',
          onPressed: () => Navigator.maybePop(context),
          style: IconButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: MusaColors.navy,
            minimumSize: const Size(44, 44),
          ),
          icon: const Icon(Icons.arrow_back_rounded, size: 23),
        ),
      ),
      title: Text(title),
    );
  }
}

// ============================================================
// BERANDA — konsep awal dipertahankan: logo, karakter, tiga menu,
// dan tombol pengaturan. Dekorasi dibuat lembut tanpa teks tambahan.
// ============================================================
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MusaColors.sky,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, viewport) {
            // Ukuran menyesuaikan layar, tetapi urutan beranda tetap sama.
            final compact = viewport.maxHeight < 700;
            final horizontalPadding = viewport.maxWidth < 360 ? 12.0 : 20.0;
            final logoHeight = compact ? 112.0 : 132.0;
            final characterHeight = compact ? 145.0 : 185.0;
            final menuHeight = compact ? 92.0 : 104.0;
            final menuGap = compact ? 9.0 : 12.0;

            return SoftBackdrop(
              child: Stack(
                children: [
                  SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.fromLTRB(
                      horizontalPadding,
                      compact ? 4 : 10,
                      horizontalPadding,
                      compact ? 16 : 24,
                    ),
                    child: Column(
                      children: [
                        SizedBox(
                          height: logoHeight,
                          width: double.infinity,
                          child: LayoutBuilder(
                            builder: (context, logoConstraints) => Center(
                              // Lebar logo mengikuti ruang yang benar-benar tersedia,
                              // sehingga tetap besar tanpa keluar dari layar.
                              child: Image.asset(
                                'assets/images/musa_wordmark.PNG',
                                width: logoConstraints.maxWidth,
                                height: logoHeight,
                                fit: BoxFit.contain,
                                alignment: Alignment.center,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: compact ? 7 : 12),
                        SizedBox(
                          height: characterHeight,
                          width: double.infinity,
                          child: Image.asset(
                            'assets/images/musa_character.PNG',
                            fit: BoxFit.contain,
                            alignment: Alignment.center,
                          ),
                        ),
                        SizedBox(height: compact ? 10 : 15),
                        MenuCard(
                          title: 'Mengenal Uang',
                          image: 'assets/images/mengenal_icon.PNG',
                          accent: MusaColors.blue,
                          tint: const Color(0xFFF8FDFF),
                          featureType: FeatureType.mengenal,
                          height: menuHeight,
                        ),
                        SizedBox(height: menuGap),
                        MenuCard(
                          title: 'Transaksi Uang',
                          image: 'assets/images/transaksi_icon.PNG',
                          accent: MusaColors.mintDeep,
                          tint: const Color(0xFFF8FFFC),
                          featureType: FeatureType.transaksi,
                          height: menuHeight,
                        ),
                        SizedBox(height: menuGap),
                        MenuCard(
                          title: 'Minta Uang',
                          image: 'assets/images/minta_icon.PNG',
                          accent: MusaColors.lilacDeep,
                          tint: const Color(0xFFFCFAFF),
                          featureType: FeatureType.mintaUang,
                          height: menuHeight,
                        ),
                      ],
                    ),
                  ),
                  // Tombol tidak mengambil ruang header, jadi logo tetap di tengah.
                  Positioned(
                    top: 3,
                    right: 4,
                    child: Tooltip(
                      message: 'Pengaturan',
                      child: Material(
                      color: Colors.white,
                      shape: const CircleBorder(),
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const SettingsScreen(),
                          ),
                        ),
                        child: Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: MusaColors.line),
                            boxShadow: [
                              BoxShadow(
                                color: MusaColors.blueDeep.withValues(alpha: 0.08),
                                blurRadius: 10,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.settings_rounded,
                            size: 24,
                            color: MusaColors.blueDeep,
                          ),
                        ),
                      ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class MenuCard extends StatefulWidget {
  final String title;
  final String image;
  final Color accent;
  final Color tint;
  final FeatureType featureType;
  final double height;

  const MenuCard({
    super.key,
    required this.title,
    required this.image,
    required this.accent,
    required this.tint,
    required this.featureType,
    this.height = 104,
  });

  @override
  State<MenuCard> createState() => _MenuCardState();
}

class _MenuCardState extends State<MenuCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final narrowScreen = MediaQuery.sizeOf(context).width < 360;
    final imageSize = narrowScreen
        ? 62.0
        : (widget.height - 18).clamp(64.0, 84.0).toDouble();
    return AnimatedScale(
      scale: _pressed ? 0.975 : 1,
      duration: const Duration(milliseconds: 120),
      curve: Curves.easeOut,
      child: Material(
        color: widget.tint,
        borderRadius: BorderRadius.circular(25),
        child: InkWell(
          borderRadius: BorderRadius.circular(25),
          onHighlightChanged: (highlighted) {
            if (mounted) setState(() => _pressed = highlighted);
          },
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => MoneyDetailScreen(
                nominal: 'Rp500_koin',
                featureType: widget.featureType,
              ),
            ),
          ),
          child: Container(
            width: double.infinity,
            height: widget.height,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              border: Border.all(
                color: widget.accent.withValues(alpha: 0.20),
                width: 1.2,
              ),
              boxShadow: [
                BoxShadow(
                  color: widget.accent.withValues(alpha: 0.09),
                  blurRadius: 13,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: imageSize,
                  height: imageSize,
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(21),
                  ),
                  child: Image.asset(widget.image, fit: BoxFit.contain),
                ),
                SizedBox(width: narrowScreen ? 9 : 15),
                Expanded(
                  child: Text(
                    widget.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: narrowScreen ? 16 : 20,
                      height: 1.15,
                      fontWeight: FontWeight.w700,
                      color: MusaColors.navy,
                    ),
                  ),
                ),
                const SizedBox(width: 5),
                Icon(
                  Icons.arrow_forward_rounded,
                  size: narrowScreen ? 19 : 23,
                  color: widget.accent,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================
// DETAIL UANG
// ============================================================
class MoneyDetailScreen extends StatefulWidget {
  final String nominal;
  final FeatureType featureType;
  const MoneyDetailScreen({
    super.key,
    required this.nominal,
    required this.featureType,
  });

  @override
  State<MoneyDetailScreen> createState() => _MoneyDetailScreenState();
}

class _MoneyDetailScreenState extends State<MoneyDetailScreen> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  final List<String> nominals = [
    'Rp500_koin',
    'Rp1.000_koin',
    'Rp1.000',
    'Rp2.000',
    'Rp5.000',
    'Rp10.000',
    'Rp20.000',
    'Rp50.000',
    'Rp100.000',
  ];
  late PageController _pageController;
  late int currentIndex;
  bool _isAudioPressed = false;

  @override
  void initState() {
    super.initState();
    currentIndex = nominals.indexOf(widget.nominal);
    if (currentIndex < 0) currentIndex = 0;
    _pageController = PageController(initialPage: currentIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    _audioPlayer.dispose();
    super.dispose();
  }

  String getMoneyName(String nominal) {
    switch (nominal) {
      case 'Rp500_koin':
        return 'Lima ratus rupiah';
      case 'Rp1.000_koin':
      case 'Rp1.000':
        return 'Seribu rupiah';
      case 'Rp2.000':
        return 'Dua ribu rupiah';
      case 'Rp5.000':
        return 'Lima ribu rupiah';
      case 'Rp10.000':
        return 'Sepuluh ribu rupiah';
      case 'Rp20.000':
        return 'Dua puluh ribu rupiah';
      case 'Rp50.000':
        return 'Lima puluh ribu rupiah';
      case 'Rp100.000':
        return 'Seratus ribu rupiah';
      default:
        return '';
    }
  }

  String getDisplayNominal(String nominal) {
    switch (nominal) {
      case 'Rp500_koin':
        return 'Rp500';
      case 'Rp1.000_koin':
        return 'Rp1.000';
      default:
        return nominal;
    }
  }

  String getSentence(String nominal) {
    final angka =
        getMoneyName(nominal).replaceAll(' rupiah', '').toLowerCase();
    if (widget.featureType == FeatureType.mengenal) {
      return '${angka[0].toUpperCase()}${angka.substring(1)} rupiah.';
    }
    if (widget.featureType == FeatureType.transaksi) {
      return 'Musa handak nukar $angka.';
    }
    return 'Musa minta duit $angka.';
  }

  String getAudioPath(String nominal) {
    late String uang;
    switch (nominal) {
      case 'Rp500_koin':
        uang = '500_koin';
        break;
      case 'Rp1.000_koin':
        uang = '1000_koin';
        break;
      case 'Rp1.000':
        uang = '1000';
        break;
      case 'Rp2.000':
        uang = '2000';
        break;
      case 'Rp5.000':
        uang = '5000';
        break;
      case 'Rp10.000':
        uang = '10000';
        break;
      case 'Rp20.000':
        uang = '20000';
        break;
      case 'Rp50.000':
        uang = '50000';
        break;
      case 'Rp100.000':
        uang = '100000';
        break;
      default:
        uang = '1000';
    }
    switch (widget.featureType) {
      case FeatureType.mengenal:
        return 'audio/mengenal_$uang.mp3';
      case FeatureType.transaksi:
        return 'audio/transaksi_$uang.mp3';
      case FeatureType.mintaUang:
        return 'audio/minta_$uang.mp3';
    }
  }

  Future<void> _playAudio(String nominal) async {
    try {
      await _audioPlayer.stop();
      await _audioPlayer.play(AssetSource(getAudioPath(nominal)));
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Suara belum tersedia.'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: MusaColors.navy,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      );
    }
  }

  Color get accent {
    switch (widget.featureType) {
      case FeatureType.mengenal:
        return MusaColors.blue;
      case FeatureType.transaksi:
        return MusaColors.mintDeep;
      case FeatureType.mintaUang:
        return MusaColors.lilacDeep;
    }
  }

  String get featureTitle {
    switch (widget.featureType) {
      case FeatureType.mengenal:
        return 'Mengenal Uang';
      case FeatureType.transaksi:
        return 'Transaksi Uang';
      case FeatureType.mintaUang:
        return 'Minta Uang';
    }
  }

  String get imagePath {
    final nominal = nominals[currentIndex];
    if (nominal == 'Rp500_koin') return 'assets/images/500_koin.PNG';
    if (nominal == 'Rp1.000_koin') return 'assets/images/1000_koin.PNG';
    return 'assets/images/${nominal.replaceAll('.', '').replaceAll('Rp', '')}.jfif';
  }

  Future<void> _changePage(int delta) async {
    final target = currentIndex + delta;
    if (target < 0 || target >= nominals.length) return;
    await _pageController.animateToPage(
      target,
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MusaColors.sky,
      appBar: MusaAppBar(title: featureTitle),
      body: SoftBackdrop(
        child: PageView.builder(
          controller: _pageController,
          itemCount: nominals.length,
          onPageChanged: (index) => setState(() => currentIndex = index),
          itemBuilder: (context, index) {
            final nominal = nominals[index];
            final isCoin = nominal.contains('_koin');
            final path = isCoin
                ? nominal == 'Rp500_koin'
                    ? 'assets/images/500_koin.PNG'
                    : 'assets/images/1000_koin.PNG'
                : 'assets/images/${nominal.replaceAll('.', '').replaceAll('Rp', '')}.jfif';
            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 22),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 13, vertical: 7),
                    decoration: BoxDecoration(
                      color: accent.withValues(alpha: 0.11),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.stars_rounded, size: 17, color: accent),
                        const SizedBox(width: 6),
                        Text(
                          isCoin ? 'Kenali uang koin' : 'Kenali uang kertas',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: accent,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    width: double.infinity,
                    height: MediaQuery.sizeOf(context).height < 700 ? 178 : 218,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Colors.white, Color(0xFFF8FDFF)],
                      ),
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: Colors.white, width: 2),
                      boxShadow: [
                        BoxShadow(
                          color: accent.withValues(alpha: 0.09),
                          blurRadius: 19,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Image.asset(path, fit: BoxFit.contain),
                  ),
                  const SizedBox(height: 17),
                  Text(
                    getDisplayNominal(nominal),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 37,
                      height: 1.1,
                      fontWeight: FontWeight.w700,
                      color: MusaColors.navy,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    getMoneyName(nominal),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 18,
                      color: MusaColors.textSoft,
                    ),
                  ),
                  const SizedBox(height: 17),
                  Semantics(
                    button: true,
                    label: 'Dengarkan suara MUSA: ${getMoneyName(nominal)}',
                    child: GestureDetector(
                    onTapDown: (_) => setState(() => _isAudioPressed = true),
                    onTapCancel: () => setState(() => _isAudioPressed = false),
                    onTapUp: (_) async {
                      setState(() => _isAudioPressed = false);
                      await _playAudio(nominal);
                    },
                    child: AnimatedScale(
                      scale: _isAudioPressed ? 0.96 : 1,
                      duration: const Duration(milliseconds: 120),
                      child: Container(
                        width: double.infinity,
                        constraints: const BoxConstraints(minHeight: 70),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 19, vertical: 12),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [accent, accent.withValues(alpha: 0.83)],
                          ),
                          borderRadius: BorderRadius.circular(23),
                          boxShadow: [
                            BoxShadow(
                              color: accent.withValues(alpha: 0.24),
                              blurRadius: 15,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 44,
                              height: 44,
                              padding: const EdgeInsets.all(7),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.23),
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Image.asset(
                                'assets/images/volume_icon.PNG',
                                fit: BoxFit.contain,
                              ),
                            ),
                            const SizedBox(width: 12),
                            const Flexible(
                              child: Text(
                                'Dengarkan suara MUSA',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 17,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    ),
                  ),
                  const SizedBox(height: 17),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(color: MusaColors.line),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          width: 66,
                          height: 66,
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            color: accent.withValues(alpha: 0.10),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Image.asset('assets/images/musa_face.PNG',
                              fit: BoxFit.contain),
                        ),
                        const SizedBox(width: 13),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'MUSA berkata:',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: MusaColors.textSoft,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                getSentence(nominal),
                                style: const TextStyle(
                                  fontSize: 18,
                                  height: 1.3,
                                  fontWeight: FontWeight.w700,
                                  color: MusaColors.navy,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      _PageArrowButton(
                        label: 'Sebelumnya',
                        icon: Icons.arrow_back_rounded,
                        accent: accent,
                        enabled: index > 0,
                        onTap: () => _changePage(-1),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          children: [
                            Text(
                              '${index + 1} dari ${nominals.length}',
                              style: const TextStyle(
                                color: MusaColors.textSoft,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 7),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: LinearProgressIndicator(
                                value: (index + 1) / nominals.length,
                                minHeight: 6,
                                backgroundColor: accent.withValues(alpha: 0.13),
                                valueColor: AlwaysStoppedAnimation<Color>(accent),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      _PageArrowButton(
                        label: 'Berikutnya',
                        icon: Icons.arrow_forward_rounded,
                        accent: accent,
                        enabled: index < nominals.length - 1,
                        onTap: () => _changePage(1),
                      ),
                    ],
                  ),
                  const SizedBox(height: 13),
                  const Text(
                    'Geser layar ke kiri atau kanan untuk melihat uang lainnya.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12, color: MusaColors.textSoft),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _PageArrowButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color accent;
  final bool enabled;
  final VoidCallback onTap;
  const _PageArrowButton({
    required this.label,
    required this.icon,
    required this.accent,
    required this.enabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.sizeOf(context).width < 360 ? 78 : 94,
      child: Material(
        color: enabled ? Colors.white : Colors.white.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: enabled ? onTap : null,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
            child: Column(
              children: [
                Icon(icon,
                    size: 21,
                    color: enabled ? accent : MusaColors.textSoft.withValues(alpha: 0.4)),
                const SizedBox(height: 3),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: MediaQuery.sizeOf(context).width < 360 ? 9 : 10,
                    color: enabled ? MusaColors.navy : MusaColors.textSoft,
                    fontWeight: FontWeight.w600,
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

// ============================================================
// PENGATURAN
// ============================================================
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MusaColors.sky,
      appBar: const MusaAppBar(title: 'Pengaturan'),
      body: SoftBackdrop(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(20, 22, 20, 26),
          child: Column(
            children: [
              _SettingsTile(
                icon: Icons.info_rounded,
                title: 'Tentang MUSA',
                accent: MusaColors.blue,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AboutMusaScreen()),
                ),
              ),
              const SizedBox(height: 15),
              _SettingsTile(
                icon: Icons.menu_book_rounded,
                title: 'Panduan Penggunaan',
                accent: MusaColors.mintDeep,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const GuideMusaScreen()),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color accent;
  final VoidCallback onTap;

  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.accent,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: accent.withValues(alpha: 0.18)),
            boxShadow: [
              BoxShadow(
                color: accent.withValues(alpha: 0.08),
                blurRadius: 13,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.13),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Icon(icon, color: accent, size: 29),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                    color: MusaColors.navy,
                  ),
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: accent, size: 27),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================
// TENTANG MUSA
// ============================================================
class AboutMusaScreen extends StatelessWidget {
  const AboutMusaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const bodyStyle = TextStyle(
      fontSize: 14,
      height: 1.55,
      color: MusaColors.textSoft,
    );
    const headingStyle = TextStyle(
      fontSize: 17,
      fontWeight: FontWeight.w700,
      color: MusaColors.navy,
    );

    return Scaffold(
      backgroundColor: MusaColors.sky,
      appBar: const MusaAppBar(title: 'Tentang MUSA'),
      body: SoftBackdrop(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 25),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(20, 22, 20, 21),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFDDF4FF), Colors.white],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: Column(
                  children: [
                    Image.asset('assets/images/musa_wordmark.PNG',
                        width: 210, fit: BoxFit.contain),
                    const SizedBox(height: 11),
                    const Text(
                      'Media Uang yang Bersuara',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: MusaColors.blueDeep,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'Versi 0.2',
                        style: TextStyle(
                          fontSize: 12,
                          color: MusaColors.textSoft,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              _AboutSection(
                icon: Icons.lightbulb_rounded,
                title: 'Tentang aplikasi',
                accent: MusaColors.blue,
                child: const Text(
                  'Aplikasi MUSA dirancang dan dikembangkan oleh Mahasiswa Jurusan Pendidikan Khusus FKIP ULM Kelompok 5 Kelas A01 Angkatan 2024 untuk memenuhi tugas Mata Kuliah Augmentative and Alternative Communication (AAC). Aplikasi ini dikembangkan sebagai media bantu berbasis visual dan suara untuk mendukung kemampuan mengenali uang serta berkomunikasi dalam kegiatan transaksi sehari-hari.',
                  style: bodyStyle,
                ),
              ),
              const SizedBox(height: 13),
              _AboutSection(
                icon: Icons.groups_rounded,
                title: 'Tim perancang',
                accent: MusaColors.mintDeep,
                child: Column(
                  children: const [
                    _TeamMember(number: '1', name: 'Fanisa Agustina'),
                    _TeamMember(number: '2', name: 'Muhammad Erwin Majid'),
                    _TeamMember(number: '3', name: 'Najwa Azzahra'),
                    _TeamMember(number: '4', name: 'Nazra'),
                    _TeamMember(number: '5', name: 'Nisrina Rianti'),
                    _TeamMember(number: '6', name: 'Nuryanazwa'),
                    _TeamMember(number: '7', name: 'Rizky Firdaus'),
                  ],
                ),
              ),
              const SizedBox(height: 13),
              _AboutSection(
                icon: Icons.handshake_rounded,
                title: 'Dukungan pengembangan',
                accent: MusaColors.lilacDeep,
                child: const Text(
                  'Sabil Ahmad — Mahasiswa UIN Antasari',
                  style: bodyStyle,
                ),
              ),
              const SizedBox(height: 13),
              _AboutSection(
                icon: Icons.shield_rounded,
                title: 'Hak penggunaan',
                accent: MusaColors.yellowDeep,
                child: const Text(
                  'Seluruh rancangan, konsep, dan materi aplikasi merupakan bagian dari karya pengembangan untuk keperluan pendidikan. Penggunaan, penyalinan, pendistribusian, atau modifikasi aplikasi di luar tujuan tersebut harus memperoleh persetujuan dari pihak yang berhak.',
                  style: bodyStyle,
                ),
              ),
              const SizedBox(height: 13),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(17),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.9),
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: MusaColors.line),
                ),
                child: const Text(
                  'Karya ini diharapkan dapat menjadi kontribusi dalam pengembangan media komunikasi alternatif yang mendukung kemandirian dan partisipasi pengguna dalam kehidupan sehari-hari.',
                  textAlign: TextAlign.center,
                  style: bodyStyle,
                ),
              ),
              const SizedBox(height: 17),
              const Text(
                '© 2026 MUSA. Seluruh hak cipta dilindungi.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 11, color: MusaColors.textSoft),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AboutSection extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color accent;
  final Widget child;
  const _AboutSection({
    required this.icon,
    required this.title,
    required this.accent,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: accent.withValues(alpha: 0.14)),
        boxShadow: [
          BoxShadow(
            color: accent.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.13),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: accent, size: 23),
              ),
              const SizedBox(width: 12),
              Expanded(child: Text(title, style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: MusaColors.navy,
              ))),
            ],
          ),
          const SizedBox(height: 13),
          child,
        ],
      ),
    );
  }
}

class _TeamMember extends StatelessWidget {
  final String number;
  final String name;
  const _TeamMember({required this.number, required this.name});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Container(
            width: 27,
            height: 27,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: MusaColors.mint,
              borderRadius: BorderRadius.circular(9),
            ),
            child: Text(number, style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: MusaColors.mintDeep,
            )),
          ),
          const SizedBox(width: 10),
          Expanded(child: Text(name, style: const TextStyle(
            fontSize: 14,
            color: MusaColors.textSoft,
          ))),
        ],
      ),
    );
  }
}

// ============================================================
// PANDUAN PENGGUNAAN
// ============================================================
class GuideMusaScreen extends StatelessWidget {
  const GuideMusaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MusaColors.sky,
      appBar: const MusaAppBar(title: 'Panduan Penggunaan'),
      body: SoftBackdrop(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFDDF4FF), Colors.white],
                  ),
                  borderRadius: BorderRadius.circular(26),
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: Row(
                  children: [
                    Image.asset('assets/images/musa_face.PNG',
                        width: 66, height: 66, fit: BoxFit.contain),
                    const SizedBox(width: 13),
                    const Expanded(
                      child: Text(
                        'Pilih menu, lalu pilih nominal uang.',
                        style: TextStyle(
                          fontSize: 17,
                          height: 1.25,
                          fontWeight: FontWeight.w700,
                          color: MusaColors.navy,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              const _GuideStep(
                number: '1',
                icon: Icons.payments_rounded,
                title: 'Mengenal Uang',
                description:
                    'Pilih nominal uang untuk mengenalinya.',
                accent: MusaColors.blue,
              ),
              const SizedBox(height: 13),
              const _GuideStep(
                number: '2',
                icon: Icons.shopping_bag_rounded,
                title: 'Transaksi Uang',
                description:
                    'Dengarkan contoh kalimat saat MUSA membeli sesuatu.',
                accent: MusaColors.mintDeep,
              ),
              const SizedBox(height: 13),
              const _GuideStep(
                number: '3',
                icon: Icons.volunteer_activism_rounded,
                title: 'Minta Uang',
                description:
                    'Dengarkan contoh kalimat saat MUSA meminta uang.',
                accent: MusaColors.lilacDeep,
              ),
              const SizedBox(height: 13),
              const _GuideStep(
                number: '4',
                icon: Icons.volume_up_rounded,
                title: 'Dengarkan Suara',
                description:
                    'Tekan tombol suara untuk memutar audio lagi.',
                accent: MusaColors.yellowDeep,
              ),
              const SizedBox(height: 13),
              const _GuideStep(
                number: '5',
                icon: Icons.swipe_rounded,
                title: 'Lihat Uang Lainnya',
                description:
                    'Geser layar atau gunakan tombol navigasi.',
                accent: Color(0xFFE78DAA),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GuideStep extends StatelessWidget {
  final String number;
  final IconData icon;
  final String title;
  final String description;
  final Color accent;
  const _GuideStep({
    required this.number,
    required this.icon,
    required this.title,
    required this.description,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(23),
        border: Border.all(color: accent.withValues(alpha: 0.15)),
        boxShadow: [
          BoxShadow(
            color: accent.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 55,
                height: 55,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.13),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Icon(icon, color: accent, size: 29),
              ),
              Positioned(
                top: -6,
                left: -6,
                child: Container(
                  width: 22,
                  height: 22,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: accent,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: Text(number, style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  )),
                ),
              ),
            ],
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: MusaColors.navy,
                )),
                const SizedBox(height: 5),
                Text(description, style: const TextStyle(
                  fontSize: 13,
                  height: 1.45,
                  color: MusaColors.textSoft,
                )),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
