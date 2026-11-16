import 'dart:async';
import 'dart:math' as math;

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

// ============================================================
// WARNA
// ============================================================
class MusaColors {
  static const sky = Color(0xFFEFF9FF);
  static const skyTop = Color(0xFFDDF3FF);
  static const skyBottom = Color(0xFFF8FCFF);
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
  static const coral = Color(0xFFE78DAA);
  static const line = Color(0xFFDCECF4);
}

// Satu tempat untuk semua gaya per fitur (warna, gradien, ikon, judul).
extension FeatureStyle on FeatureType {
  String get title => switch (this) {
        FeatureType.mengenal => 'Mengenal Uang',
        FeatureType.transaksi => 'Transaksi Uang',
        FeatureType.mintaUang => 'Minta Uang',
      };

  Color get accent => switch (this) {
        FeatureType.mengenal => MusaColors.blue,
        FeatureType.transaksi => MusaColors.mintDeep,
        FeatureType.mintaUang => MusaColors.lilacDeep,
      };

  List<Color> get gradient => switch (this) {
        FeatureType.mengenal => const [Color(0xFF5CC4F6), Color(0xFF2F8FC4)],
        FeatureType.transaksi => const [Color(0xFF6DD6B2), Color(0xFF3D9E82)],
        FeatureType.mintaUang => const [Color(0xFFA99CEC), Color(0xFF7A68D4)],
      };

  String get iconAsset => switch (this) {
        FeatureType.mengenal => 'assets/images/mengenal_icon.PNG',
        FeatureType.transaksi => 'assets/images/transaksi_icon.PNG',
        FeatureType.mintaUang => 'assets/images/minta_icon.PNG',
      };
}

// ============================================================
// DATA UANG
// ============================================================
class MoneyItem {
  final String id;
  final String display;
  final String spoken;
  final String audioKey;
  final String image;
  final bool isCoin;

  const MoneyItem({
    required this.id,
    required this.display,
    required this.spoken,
    required this.audioKey,
    required this.image,
    this.isCoin = false,
  });

  String get number => display.substring(2);

  String audioPath(FeatureType f) {
    switch (f) {
      case FeatureType.mengenal:
        return 'audio/mengenal_$audioKey.mp3';
      case FeatureType.transaksi:
        return 'audio/transaksi_$audioKey.mp3';
      case FeatureType.mintaUang:
        return 'audio/minta_$audioKey.mp3';
    }
  }

  String sentence(FeatureType f) {
    final angka = spoken.replaceAll(' rupiah', '').toLowerCase();
    switch (f) {
      case FeatureType.mengenal:
        return '${angka[0].toUpperCase()}${angka.substring(1)} rupiah.';
      case FeatureType.transaksi:
        return 'Musa handak nukar $angka.';
      case FeatureType.mintaUang:
        return 'Musa minta duit $angka.';
    }
  }
}

const moneyItems = <MoneyItem>[
  MoneyItem(
    id: 'Rp500_koin',
    display: 'Rp500',
    spoken: 'Lima ratus rupiah',
    audioKey: '500_koin',
    image: 'assets/images/500_koin.PNG',
    isCoin: true,
  ),
  MoneyItem(
    id: 'Rp1.000_koin',
    display: 'Rp1.000',
    spoken: 'Seribu rupiah',
    audioKey: '1000_koin',
    image: 'assets/images/1000_koin.PNG',
    isCoin: true,
  ),
  MoneyItem(
    id: 'Rp1.000',
    display: 'Rp1.000',
    spoken: 'Seribu rupiah',
    audioKey: '1000',
    image: 'assets/images/1000.jfif',
  ),
  MoneyItem(
    id: 'Rp2.000',
    display: 'Rp2.000',
    spoken: 'Dua ribu rupiah',
    audioKey: '2000',
    image: 'assets/images/2000.jfif',
  ),
  MoneyItem(
    id: 'Rp5.000',
    display: 'Rp5.000',
    spoken: 'Lima ribu rupiah',
    audioKey: '5000',
    image: 'assets/images/5000.jfif',
  ),
  MoneyItem(
    id: 'Rp10.000',
    display: 'Rp10.000',
    spoken: 'Sepuluh ribu rupiah',
    audioKey: '10000',
    image: 'assets/images/10000.jfif',
  ),
  MoneyItem(
    id: 'Rp20.000',
    display: 'Rp20.000',
    spoken: 'Dua puluh ribu rupiah',
    audioKey: '20000',
    image: 'assets/images/20000.jfif',
  ),
  MoneyItem(
    id: 'Rp50.000',
    display: 'Rp50.000',
    spoken: 'Lima puluh ribu rupiah',
    audioKey: '50000',
    image: 'assets/images/50000.jfif',
  ),
  MoneyItem(
    id: 'Rp100.000',
    display: 'Rp100.000',
    spoken: 'Seratus ribu rupiah',
    audioKey: '100000',
    image: 'assets/images/100000.jfif',
  ),
];

// ============================================================
// PENGATURAN GLOBAL (disimpan di memori selama aplikasi berjalan)
// ============================================================
class MusaSettings {
  static final ValueNotifier<bool> autoPlay = ValueNotifier<bool>(false);
  static final ValueNotifier<bool> haptics = ValueNotifier<bool>(true);

  static void tap() {
    if (haptics.value) HapticFeedback.selectionClick();
  }

  static void soft() {
    if (haptics.value) HapticFeedback.lightImpact();
  }
}

// Gambar aman: kalau aset hilang, tidak crash.
Widget musaImage(
  String path, {
  BoxFit fit = BoxFit.contain,
  double? width,
  double? height,
}) {
  return Image.asset(
    path,
    fit: fit,
    width: width,
    height: height,
    filterQuality: FilterQuality.high,
    errorBuilder: (context, error, stack) => const Center(
      child: Icon(
        Icons.image_not_supported_rounded,
        color: MusaColors.textSoft,
      ),
    ),
  );
}

// Transisi halaman: fade + geser lembut.
Route<T> musaRoute<T>(Widget page) {
  return PageRouteBuilder<T>(
    transitionDuration: const Duration(milliseconds: 380),
    reverseTransitionDuration: const Duration(milliseconds: 300),
    pageBuilder: (context, animation, secondary) => page,
    transitionsBuilder: (context, animation, secondary, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
        reverseCurve: Curves.easeInCubic,
      );
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0.07, 0),
            end: Offset.zero,
          ).animate(curved),
          child: child,
        ),
      );
    },
  );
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
          backgroundColor: Colors.transparent,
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
      // Batasi pembesaran teks sistem agar layout tetap rapi.
      builder: (context, child) {
        final mq = MediaQuery.of(context);
        return MediaQuery(
          data: mq.copyWith(
            textScaler: mq.textScaler.clamp(
              minScaleFactor: 0.9,
              maxScaleFactor: 1.3,
            ),
          ),
          child: child ?? const SizedBox.shrink(),
        );
      },
      home: const HomeScreen(),
    );
  }
}

// ============================================================
// KOMPONEN UMUM
// ============================================================

// Tombol/kartu dengan efek tekan membal + getaran halus.
class Pressable extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final double pressedScale;
  final String? semanticLabel;
  final bool haptic;

  const Pressable({
    super.key,
    required this.child,
    this.onTap,
    this.pressedScale = 0.96,
    this.semanticLabel,
    this.haptic = true,
  });

  @override
  State<Pressable> createState() => _PressableState();
}

class _PressableState extends State<Pressable> {
  bool _down = false;

  void _set(bool value) {
    if (_down != value && mounted) setState(() => _down = value);
  }

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onTap != null;
    return Semantics(
      button: true,
      enabled: enabled,
      label: widget.semanticLabel,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: enabled ? (_) => _set(true) : null,
        onTapUp: (_) => _set(false),
        onTapCancel: () => _set(false),
        onTap: enabled
            ? () {
                if (widget.haptic) MusaSettings.tap();
                widget.onTap!();
              }
            : null,
        child: AnimatedScale(
          scale: _down ? widget.pressedScale : 1,
          duration: const Duration(milliseconds: 150),
          curve: _down ? Curves.easeOut : Curves.easeOutBack,
          child: widget.child,
        ),
      ),
    );
  }
}

// Muncul bertahap (fade + geser) saat layar dibuka.
class Reveal extends StatefulWidget {
  final Widget child;
  final int index;
  final Offset offset;

  const Reveal({
    super.key,
    required this.child,
    this.index = 0,
    this.offset = const Offset(0, 0.12),
  });

  @override
  State<Reveal> createState() => _RevealState();
}

class _RevealState extends State<Reveal> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 600),
  );
  Timer? _timer;
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (MediaQuery.of(context).disableAnimations) {
      _c.value = 1;
      return;
    }
    _timer = Timer(Duration(milliseconds: 70 + 90 * widget.index), () {
      if (mounted) _c.forward();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      child: widget.child,
      builder: (context, child) {
        final fade = Curves.easeOut.transform(_c.value);
        final move = Curves.easeOutCubic.transform(_c.value);
        return Opacity(
          opacity: fade,
          child: FractionalTranslation(
            translation: Offset(
              widget.offset.dx * (1 - move),
              widget.offset.dy * (1 - move),
            ),
            child: child,
          ),
        );
      },
    );
  }
}

// Melayang naik-turun pelan (idle animation).
class Floating extends StatefulWidget {
  final Widget child;
  final double amplitude;
  final Duration period;

  const Floating({
    super.key,
    required this.child,
    this.amplitude = 6,
    this.period = const Duration(milliseconds: 2600),
  });

  @override
  State<Floating> createState() => _FloatingState();
}

class _FloatingState extends State<Floating>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: widget.period,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.of(context).disableAnimations) {
      _c.stop();
    } else if (!_c.isAnimating) {
      _c.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      child: widget.child,
      builder: (context, child) => Transform.translate(
        offset: Offset(0, -widget.amplitude * Curves.easeInOut.transform(_c.value)),
        child: child,
      ),
    );
  }
}

// Latar bergradasi dengan cahaya lembut + koin kecil yang melayang naik.
class AnimatedBackdrop extends StatefulWidget {
  final Color accent;
  const AnimatedBackdrop({super.key, this.accent = MusaColors.blue});

  @override
  State<AnimatedBackdrop> createState() => _AnimatedBackdropState();
}

class _AnimatedBackdropState extends State<AnimatedBackdrop>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 24),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.of(context).disableAnimations) {
      _c.stop();
    } else if (!_c.isAnimating) {
      _c.repeat();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [MusaColors.skyTop, MusaColors.sky, MusaColors.skyBottom],
        ),
      ),
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size.infinite,
          painter: _BackdropPainter(_c, widget.accent),
        ),
      ),
    );
  }
}

class _BackdropPainter extends CustomPainter {
  final Animation<double> t;
  final Color accent;
  _BackdropPainter(this.t, this.accent) : super(repaint: t);

  // x, fase, radius, kecepatan (1/2), goyangan
  static const _coins = <List<double>>[
    [0.12, 0.00, 14, 1, 18],
    [0.30, 0.35, 9, 2, 12],
    [0.52, 0.70, 18, 1, 22],
    [0.74, 0.15, 11, 2, 14],
    [0.90, 0.55, 15, 1, 16],
    [0.42, 0.90, 8, 2, 10],
  ];

  void _glow(Canvas canvas, Offset c, double r, Color color) {
    final paint = Paint()
      ..shader = RadialGradient(
        colors: [color, color.withValues(alpha: 0)],
      ).createShader(Rect.fromCircle(center: c, radius: r));
    canvas.drawCircle(c, r, paint);
  }

  @override
  void paint(Canvas canvas, Size size) {
    final v = t.value;
    final a = v * 2 * math.pi;

    _glow(
      canvas,
      Offset(size.width * 0.95 + math.sin(a) * 18,
          size.height * 0.04 + math.cos(a) * 14),
      170,
      accent.withValues(alpha: 0.22),
    );
    _glow(
      canvas,
      Offset(size.width * 0.02 + math.cos(a) * 20,
          size.height * 0.82 + math.sin(a) * 16),
      150,
      MusaColors.mintDeep.withValues(alpha: 0.16),
    );
    _glow(
      canvas,
      Offset(size.width * 0.78 + math.sin(a + 1) * 16,
          size.height * 0.58 + math.cos(a + 2) * 20),
      120,
      MusaColors.lilacDeep.withValues(alpha: 0.10),
    );

    final fill = Paint();
    final ring = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6;

    for (final c in _coins) {
      final p = ((v * c[3]) + c[1]) % 1.0;
      final y = size.height * (1.08 - p * 1.2);
      final x = size.width * c[0] +
          math.sin(p * 2 * math.pi * 2 + c[1] * 6) * c[4];
      final double fade = math.sin(p * math.pi).clamp(0.0, 1.0).toDouble();
      final o = Offset(x, y);
      fill.color = Colors.white.withValues(alpha: 0.6 * fade);
      ring.color = accent.withValues(alpha: 0.25 * fade);
      canvas.drawCircle(o, c[2], fill);
      canvas.drawCircle(o, c[2], ring);
      canvas.drawCircle(o, c[2] * 0.62, ring);
    }
  }

  @override
  bool shouldRepaint(covariant _BackdropPainter old) => old.accent != accent;
}

// Scaffold standar MUSA: latar animasi di belakang, app bar transparan.
class MusaScaffold extends StatelessWidget {
  final String? title;
  final Color accent;
  final Widget body;

  const MusaScaffold({
    super.key,
    this.title,
    this.accent = MusaColors.blue,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(child: AnimatedBackdrop(accent: accent)),
        Positioned.fill(
          child: Scaffold(
            backgroundColor: Colors.transparent,
            appBar: title == null ? null : MusaAppBar(title: title!),
            body: body,
          ),
        ),
      ],
    );
  }
}

class MusaAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  const MusaAppBar({super.key, required this.title});

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      scrolledUnderElevation: 0,
      elevation: 0,
      leadingWidth: 66,
      leading: Padding(
        padding: const EdgeInsets.only(left: 14),
        child: Center(
          child: Pressable(
            semanticLabel: 'Kembali',
            onTap: () => Navigator.maybePop(context),
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                border: Border.all(color: MusaColors.line),
                boxShadow: [
                  BoxShadow(
                    color: MusaColors.blueDeep.withValues(alpha: 0.10),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: const Icon(
                Icons.arrow_back_rounded,
                size: 23,
                color: MusaColors.navy,
              ),
            ),
          ),
        ),
      ),
      title: Text(title),
    );
  }
}

// ============================================================
// BERANDA
// ============================================================
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late final AnimationController _bob = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2600),
  );
  late final AnimationController _tap = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 700),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.of(context).disableAnimations) {
      _bob.stop();
    } else if (!_bob.isAnimating) {
      _bob.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _bob.dispose();
    _tap.dispose();
    super.dispose();
  }

  Widget _character(double height) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        MusaSettings.soft();
        _tap.forward(from: 0);
      },
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: AnimatedBuilder(
          animation: Listenable.merge([_bob, _tap]),
          builder: (context, _) {
            final bob = Curves.easeInOut.transform(_bob.value);
            final s = math.sin(_tap.value * math.pi);
            final wiggle =
                math.sin(_tap.value * math.pi * 4) * 0.07 * (1 - _tap.value);
            return Stack(
              children: [
                // Bayangan di lantai: mengecil saat karakter naik.
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Transform.scale(
                    scale: 1 - 0.14 * bob,
                    child: Container(
                      width: height * 0.6,
                      height: 14,
                      decoration: BoxDecoration(
                        color: MusaColors.blueDeep
                            .withValues(alpha: 0.11 - 0.04 * bob),
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
                Positioned.fill(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: Transform.translate(
                      offset: Offset(0, -10 * bob - 8 * s),
                      child: Transform.rotate(
                        angle: wiggle,
                        alignment: Alignment.bottomCenter,
                        child: Transform.scale(
                          scaleX: 1 - 0.04 * s,
                          scaleY: 1 + 0.08 * s,
                          alignment: Alignment.bottomCenter,
                          child: musaImage('assets/images/musa_character.PNG'),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MusaScaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, viewport) {
            final compact = viewport.maxHeight < 700;
            final horizontalPadding = viewport.maxWidth < 360 ? 12.0 : 20.0;
            final logoHeight = compact ? 112.0 : 132.0;
            final characterHeight = compact ? 150.0 : 192.0;
            final menuHeight = compact ? 92.0 : 104.0;
            final menuGap = compact ? 9.0 : 12.0;

            return Stack(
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
                      Reveal(
                        index: 0,
                        offset: const Offset(0, -0.18),
                        child: SizedBox(
                          height: logoHeight,
                          width: double.infinity,
                          child: musaImage('assets/images/musa_wordmark.PNG'),
                        ),
                      ),
                      SizedBox(height: compact ? 7 : 12),
                      Reveal(
                        index: 1,
                        offset: const Offset(0, 0.2),
                        child: _character(characterHeight),
                      ),
                      SizedBox(height: compact ? 10 : 15),
                      Reveal(
                        index: 2,
                        offset: const Offset(0.14, 0),
                        child: MenuCard(
                          title: 'Mengenal Uang',
                          image: 'assets/images/mengenal_icon.PNG',
                          accent: MusaColors.blue,
                          tint: const Color(0xFFF8FDFF),
                          featureType: FeatureType.mengenal,
                          height: menuHeight,
                        ),
                      ),
                      SizedBox(height: menuGap),
                      Reveal(
                        index: 3,
                        offset: const Offset(-0.14, 0),
                        child: MenuCard(
                          title: 'Transaksi Uang',
                          image: 'assets/images/transaksi_icon.PNG',
                          accent: MusaColors.mintDeep,
                          tint: const Color(0xFFF8FFFC),
                          featureType: FeatureType.transaksi,
                          height: menuHeight,
                        ),
                      ),
                      SizedBox(height: menuGap),
                      Reveal(
                        index: 4,
                        offset: const Offset(0.14, 0),
                        child: MenuCard(
                          title: 'Minta Uang',
                          image: 'assets/images/minta_icon.PNG',
                          accent: MusaColors.lilacDeep,
                          tint: const Color(0xFFFCFAFF),
                          featureType: FeatureType.mintaUang,
                          height: menuHeight,
                        ),
                      ),
                    ],
                  ),
                ),
                const Positioned(top: 3, right: 4, child: _GearButton()),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _GearButton extends StatefulWidget {
  const _GearButton();

  @override
  State<_GearButton> createState() => _GearButtonState();
}

class _GearButtonState extends State<_GearButton> {
  double _turns = 0;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: 'Pengaturan',
      child: Pressable(
        semanticLabel: 'Pengaturan',
        pressedScale: 0.9,
        onTap: () {
          setState(() => _turns += 0.5);
          Navigator.push(context, musaRoute(const SettingsScreen()));
        },
        child: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            border: Border.all(color: MusaColors.line),
            boxShadow: [
              BoxShadow(
                color: MusaColors.blueDeep.withValues(alpha: 0.10),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: AnimatedRotation(
            turns: _turns,
            duration: const Duration(milliseconds: 600),
            curve: Curves.easeOutBack,
            child: const Icon(
              Icons.settings_rounded,
              size: 24,
              color: MusaColors.blueDeep,
            ),
          ),
        ),
      ),
    );
  }
}

class MenuCard extends StatelessWidget {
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
  Widget build(BuildContext context) {
    final narrow = MediaQuery.sizeOf(context).width < 360;
    final imageSize =
        narrow ? 62.0 : (height - 18).clamp(64.0, 84.0).toDouble();

    return Pressable(
      pressedScale: 0.97,
      semanticLabel: title,
      onTap: () => Navigator.push(
        context,
        musaRoute(
          MoneyDetailScreen(
            nominal: 'Rp500_koin',
            featureType: featureType,
          ),
        ),
      ),
      child: Container(
        width: double.infinity,
        height: height,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [
              tint,
              Color.alphaBlend(accent.withValues(alpha: 0.13), Colors.white),
            ],
          ),
          borderRadius: BorderRadius.circular(26),
          border: Border.all(color: accent.withValues(alpha: 0.24), width: 1.3),
          boxShadow: [
            BoxShadow(
              color: accent.withValues(alpha: 0.14),
              blurRadius: 16,
              offset: const Offset(0, 7),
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
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: accent.withValues(alpha: 0.14)),
              ),
              child: musaImage(image),
            ),
            SizedBox(width: narrow ? 9 : 15),
            Expanded(
              child: Text(
                title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: narrow ? 16 : 20,
                  height: 1.15,
                  fontWeight: FontWeight.w700,
                  color: MusaColors.navy,
                ),
              ),
            ),
            const SizedBox(width: 6),
            Container(
              width: narrow ? 34 : 40,
              height: narrow ? 34 : 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: featureType.gradient,
                ),
                boxShadow: [
                  BoxShadow(
                    color: accent.withValues(alpha: 0.30),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Icon(
                Icons.arrow_forward_rounded,
                size: narrow ? 19 : 22,
                color: Colors.white,
              ),
            ),
          ],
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

class _MoneyDetailScreenState extends State<MoneyDetailScreen>
    with TickerProviderStateMixin {
  final AudioPlayer _audio = AudioPlayer();
  late final PageController _pages;
  late int _index;
  bool _playing = false;
  bool _hintVisible = true;
  Timer? _autoTimer;
  StreamSubscription<PlayerState>? _stateSub;
  StreamSubscription<void>? _doneSub;

  late final AnimationController _wave = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  );
  late final AnimationController _burst = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  );
  final List<GlobalKey> _chipKeys =
      List.generate(moneyItems.length, (_) => GlobalKey());

  FeatureType get _f => widget.featureType;

  @override
  void initState() {
    super.initState();
    _index = moneyItems.indexWhere((m) => m.id == widget.nominal);
    if (_index < 0) _index = 0;
    _pages = PageController(initialPage: _index);

    _audio.setReleaseMode(ReleaseMode.stop);
    _stateSub = _audio.onPlayerStateChanged.listen((s) {
      _setPlaying(s == PlayerState.playing);
    });
    _doneSub = _audio.onPlayerComplete.listen((_) => _setPlaying(false));

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _precacheAround(_index);
      _scrollStripTo(_index, animate: false);
      if (MusaSettings.autoPlay.value) {
        _autoTimer = Timer(const Duration(milliseconds: 650), () {
          if (mounted) _play(moneyItems[_index]);
        });
      }
    });
  }

  @override
  void dispose() {
    _autoTimer?.cancel();
    _stateSub?.cancel();
    _doneSub?.cancel();
    _wave.dispose();
    _burst.dispose();
    _pages.dispose();
    _audio.dispose();
    super.dispose();
  }

  void _setPlaying(bool value) {
    if (!mounted || value == _playing) return;
    setState(() => _playing = value);
    if (value) {
      _wave.repeat();
    } else {
      _wave.stop();
      _wave.value = 0;
    }
  }

  void _precacheAround(int i) {
    for (final j in [i - 1, i, i + 1]) {
      if (j < 0 || j >= moneyItems.length) continue;
      precacheImage(
        AssetImage(moneyItems[j].image),
        context,
        onError: (e, s) {},
      );
    }
  }

  void _scrollStripTo(int i, {bool animate = true}) {
    final ctx = _chipKeys[i].currentContext;
    if (ctx == null) return;
    Scrollable.ensureVisible(
      ctx,
      alignment: 0.5,
      duration: animate ? const Duration(milliseconds: 320) : Duration.zero,
      curve: Curves.easeOutCubic,
    );
  }

  Future<void> _play(MoneyItem item) async {
    _burst.forward(from: 0);
    try {
      await _audio.stop();
      await _audio.play(AssetSource(item.audioPath(_f)));
    } catch (_) {
      _showMissing();
    }
  }

  void _showMissing() {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: MusaColors.navy,
          margin: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          content: const Row(
            children: [
              Icon(Icons.volume_off_rounded, color: Colors.white, size: 20),
              SizedBox(width: 10),
              Text('Suara belum tersedia.'),
            ],
          ),
        ),
      );
  }

  void _onPageChanged(int i) {
    _autoTimer?.cancel();
    _audio.stop();
    MusaSettings.tap();
    setState(() {
      _index = i;
      _hintVisible = false;
    });
    _precacheAround(i);
    _scrollStripTo(i);
    if (MusaSettings.autoPlay.value) {
      _autoTimer = Timer(const Duration(milliseconds: 380), () {
        if (mounted && _index == i) _play(moneyItems[i]);
      });
    }
  }

  void _goTo(int target) {
    if (target < 0 || target >= moneyItems.length) return;
    _pages.animateToPage(
      target,
      duration: Duration(milliseconds: 260 + 50 * (target - _index).abs()),
      curve: Curves.easeOutCubic,
    );
  }

  double get _page {
    if (_pages.hasClients && _pages.position.haveDimensions) {
      return _pages.page ?? _index.toDouble();
    }
    return _index.toDouble();
  }

  // ---------- UI ----------

  @override
  Widget build(BuildContext context) {
    return MusaScaffold(
      title: _f.title,
      accent: _f.accent,
      body: Column(
        children: [
          _buildStrip(),
          Expanded(
            child: PageView.builder(
              controller: _pages,
              physics: const BouncingScrollPhysics(),
              itemCount: moneyItems.length,
              onPageChanged: _onPageChanged,
              itemBuilder: (context, i) {
                return AnimatedBuilder(
                  animation: _pages,
                  child: _buildPageContent(i),
                  builder: (context, child) {
                    final d = (i - _page).clamp(-1.0, 1.0).toDouble();
                    return Transform.translate(
                      offset: Offset(d * -24, 0),
                      child: Transform.scale(
                        scale: 1 - 0.10 * d.abs(),
                        child: Opacity(
                          opacity: 1 - 0.65 * d.abs(),
                          child: child,
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          _buildBottomBar(),
        ],
      ),
    );
  }

  Widget _buildStrip() {
    final accent = _f.accent;
    return SizedBox(
      height: 62,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 4, 0, 6),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(17),
                border: Border.all(
                  color: accent.withValues(alpha: 0.25),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: accent.withValues(alpha: 0.14),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: musaImage(_f.iconAsset),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: ShaderMask(
                blendMode: BlendMode.dstIn,
                shaderCallback: (rect) => const LinearGradient(
                  colors: [Colors.white, Colors.white, Colors.transparent],
                  stops: [0, 0.9, 1],
                ).createShader(rect),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.only(right: 24, top: 4, bottom: 4),
                  child: Row(
                    children: [
                      for (int i = 0; i < moneyItems.length; i++)
                        Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: _NominalChip(
                            key: _chipKeys[i],
                            item: moneyItems[i],
                            selected: i == _index,
                            accent: accent,
                            onTap: () {
                              if (i == _index) {
                                _play(moneyItems[i]);
                              } else {
                                _goTo(i);
                              }
                            },
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPageContent(int i) {
    final item = moneyItems[i];
    final active = i == _index && _playing;
    final h = MediaQuery.sizeOf(context).height;
    final cardH = h < 640 ? 150.0 : (h < 700 ? 172.0 : (h < 800 ? 206.0 : 232.0));

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 16),
      child: Column(
        children: [
          _buildMoneyCard(item, i, cardH, active),
          const SizedBox(height: 16),
          _buildNominalTitle(item),
          const SizedBox(height: 16),
          _buildAudioButton(item, active),
          const SizedBox(height: 16),
          _buildSpeech(item, active),
        ],
      ),
    );
  }

  Widget _buildMoneyCard(MoneyItem item, int i, double h, bool active) {
    final accent = _f.accent;
    return Pressable(
      pressedScale: 0.97,
      semanticLabel: 'Ketuk gambar untuk mendengar ${item.spoken}',
      onTap: () => _play(item),
      child: Container(
        width: double.infinity,
        height: h,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.white,
              Color.alphaBlend(accent.withValues(alpha: 0.10), Colors.white),
            ],
          ),
          borderRadius: BorderRadius.circular(32),
          border: Border.all(color: Colors.white, width: 2.5),
          boxShadow: [
            BoxShadow(
              color: accent.withValues(alpha: active ? 0.30 : 0.18),
              blurRadius: active ? 32 : 24,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  gradient: RadialGradient(
                    radius: 0.75,
                    colors: [
                      accent.withValues(alpha: 0.16),
                      accent.withValues(alpha: 0),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 30, 20, 16),
              child: Center(
                child: AnimatedScale(
                  scale: active ? 1.05 : 1,
                  duration: const Duration(milliseconds: 320),
                  curve: Curves.easeOutBack,
                  child: Floating(
                    amplitude: 4,
                    period: const Duration(milliseconds: 3000),
                    child: musaImage(item.image),
                  ),
                ),
              ),
            ),
            Positioned(
              top: 12,
              left: 12,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.13),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.stars_rounded, size: 16, color: accent),
                    const SizedBox(width: 6),
                    Text(
                      item.isCoin ? 'Kenali uang koin' : 'Kenali uang kertas',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: accent,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Positioned.fill(
              child: IgnorePointer(
                child: CustomPaint(
                  painter: _SparklePainter(
                    i == _index ? _burst : kAlwaysDismissedAnimation,
                    accent,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNominalTitle(MoneyItem item) {
    return Column(
      children: [
        ShaderMask(
          blendMode: BlendMode.srcIn,
          shaderCallback: (rect) => LinearGradient(
            colors: [MusaColors.navy, _f.accent],
          ).createShader(rect),
          child: Text.rich(
            TextSpan(
              children: [
                const TextSpan(
                  text: 'Rp',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
                ),
                TextSpan(
                  text: item.number,
                  style: const TextStyle(
                    fontSize: 44,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white, height: 1.05),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          item.spoken,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 18, color: MusaColors.textSoft),
        ),
      ],
    );
  }

  Widget _buildAudioButton(MoneyItem item, bool active) {
    final accent = _f.accent;
    return Pressable(
      pressedScale: 0.95,
      semanticLabel: 'Dengarkan suara MUSA: ${item.spoken}',
      onTap: () => _play(item),
      child: AnimatedBuilder(
        animation: _wave,
        builder: (context, child) {
          final pulse =
              active ? (0.5 + 0.5 * math.sin(_wave.value * 2 * math.pi)) : 0.0;
          return Container(
            width: double.infinity,
            constraints: const BoxConstraints(minHeight: 72),
            padding: const EdgeInsets.symmetric(horizontal: 19, vertical: 12),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: _f.gradient,
              ),
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: accent.withValues(alpha: 0.28 + 0.14 * pulse),
                  blurRadius: 16 + 14 * pulse,
                  spreadRadius: 3 * pulse,
                  offset: const Offset(0, 7),
                ),
              ],
            ),
            child: child,
          );
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 46,
              height: 46,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.24),
                borderRadius: BorderRadius.circular(16),
              ),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 220),
                child: active
                    ? Center(
                        key: const ValueKey('eq'),
                        child: _Equalizer(
                          animation: _wave,
                          color: Colors.white,
                        ),
                      )
                    : KeyedSubtree(
                        key: const ValueKey('icon'),
                        child: musaImage('assets/images/volume_icon.PNG'),
                      ),
              ),
            ),
            const SizedBox(width: 12),
            Flexible(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 220),
                child: Text(
                  active ? 'MUSA sedang bicara…' : 'Dengarkan suara MUSA',
                  key: ValueKey(active),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSpeech(MoneyItem item, bool active) {
    final accent = _f.accent;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        AnimatedBuilder(
          animation: _wave,
          builder: (context, child) {
            final talk = active
                ? 0.5 + 0.5 * math.sin(_wave.value * 4 * math.pi)
                : 0.0;
            return Transform.rotate(
              angle: active ? math.sin(_wave.value * 2 * math.pi) * 0.06 : 0,
              child: Transform.scale(scale: 1 + 0.08 * talk, child: child),
            );
          },
          child: Container(
            width: 72,
            height: 72,
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(
                color: accent.withValues(alpha: active ? 0.7 : 0.3),
                width: 2.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: accent.withValues(alpha: 0.16),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: musaImage('assets/images/musa_face.PNG'),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            padding: const EdgeInsets.fromLTRB(16, 13, 16, 14),
            decoration: BoxDecoration(
              color: active
                  ? Color.alphaBlend(accent.withValues(alpha: 0.10), Colors.white)
                  : Colors.white,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(6),
                topRight: Radius.circular(24),
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
              border: Border.all(
                color: accent.withValues(alpha: active ? 0.45 : 0.18),
                width: 1.4,
              ),
              boxShadow: [
                BoxShadow(
                  color: accent.withValues(alpha: 0.08),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'MUSA berkata:',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: accent,
                  ),
                ),
                const SizedBox(height: 4),
                AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 250),
                  style: TextStyle(
                    fontFamily: 'Fredoka',
                    fontSize: 18,
                    height: 1.3,
                    fontWeight: FontWeight.w700,
                    color: active ? MusaColors.blueDeep : MusaColors.navy,
                  ),
                  child: Text(item.sentence(_f)),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomBar() {
    final accent = _f.accent;
    final n = moneyItems.length;
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedSize(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOut,
              child: _hintVisible
                  ? const Padding(
                      padding: EdgeInsets.only(bottom: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.swipe_rounded,
                              size: 16, color: MusaColors.textSoft),
                          SizedBox(width: 6),
                          Flexible(
                            child: Text(
                              'Geser layar ke kiri atau kanan untuk melihat uang lainnya.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 12,
                                color: MusaColors.textSoft,
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  : const SizedBox(width: double.infinity, height: 0),
            ),
            Row(
              children: [
                _PageArrowButton(
                  label: 'Sebelumnya',
                  icon: Icons.arrow_back_rounded,
                  accent: accent,
                  enabled: _index > 0,
                  onTap: () => _goTo(_index - 1),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    children: [
                      Text(
                        '${_index + 1} dari $n',
                        style: const TextStyle(
                          color: MusaColors.textSoft,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 7),
                      Container(
                        height: 8,
                        decoration: BoxDecoration(
                          color: accent.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: AnimatedFractionallySizedBox(
                            duration: const Duration(milliseconds: 350),
                            curve: Curves.easeOutCubic,
                            widthFactor: (_index + 1) / n,
                            heightFactor: 1,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(colors: _f.gradient),
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                          ),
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
                  enabled: _index < n - 1,
                  onTap: () => _goTo(_index + 1),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _NominalChip extends StatelessWidget {
  final MoneyItem item;
  final bool selected;
  final Color accent;
  final VoidCallback onTap;

  const _NominalChip({
    super.key,
    required this.item,
    required this.selected,
    required this.accent,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Pressable(
      pressedScale: 0.93,
      semanticLabel: '${item.spoken}${item.isCoin ? ", koin" : ""}',
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
        decoration: BoxDecoration(
          color: selected ? accent : Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: selected ? accent : accent.withValues(alpha: 0.2),
          ),
          boxShadow: [
            BoxShadow(
              color: accent.withValues(alpha: selected ? 0.30 : 0.05),
              blurRadius: selected ? 12 : 6,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              item.isCoin
                  ? Icons.monetization_on_rounded
                  : Icons.payments_rounded,
              size: 16,
              color: selected ? Colors.white : accent,
            ),
            const SizedBox(width: 6),
            Text(
              item.display,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: selected ? Colors.white : MusaColors.navy,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Equalizer extends StatelessWidget {
  final Animation<double> animation;
  final Color color;
  const _Equalizer({required this.animation, required this.color});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, _) {
        final t = animation.value * 2 * math.pi;
        return Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            for (int k = 0; k < 4; k++)
              Container(
                width: 4,
                height: 8 + 18 * (0.5 + 0.5 * math.sin(t + k * 1.3)),
                margin: const EdgeInsets.symmetric(horizontal: 1.5),
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
          ],
        );
      },
    );
  }
}

// Percikan bintang saat uang diketuk / suara diputar.
class _SparklePainter extends CustomPainter {
  final Animation<double> t;
  final Color color;
  _SparklePainter(this.t, this.color) : super(repaint: t);

  void _star(Canvas canvas, Offset c, double r, Color col) {
    final path = Path()
      ..moveTo(c.dx, c.dy - r)
      ..quadraticBezierTo(c.dx, c.dy, c.dx + r, c.dy)
      ..quadraticBezierTo(c.dx, c.dy, c.dx, c.dy + r)
      ..quadraticBezierTo(c.dx, c.dy, c.dx - r, c.dy)
      ..quadraticBezierTo(c.dx, c.dy, c.dx, c.dy - r)
      ..close();
    canvas.drawPath(path, Paint()..color = col);
  }

  @override
  void paint(Canvas canvas, Size size) {
    final v = t.value;
    if (v <= 0 || v >= 1) return;
    final center = size.center(Offset.zero);
    final ease = Curves.easeOutCubic.transform(v);
    final double fade = (1 - v).clamp(0.0, 1.0).toDouble();
    final rx = size.width * 0.46;
    final ry = size.height * 0.46;

    for (int k = 0; k < 10; k++) {
      final ang = (k / 10) * 2 * math.pi + 0.3;
      final scale = (0.45 + 0.55 * ease) * (k.isEven ? 1.0 : 0.78);
      final p = center +
          Offset(math.cos(ang) * rx * scale, math.sin(ang) * ry * scale);
      final r = (k.isEven ? 8.0 : 5.0) * (0.6 + 0.4 * fade);
      final col = (k % 3 == 0 ? MusaColors.yellowDeep : color)
          .withValues(alpha: 0.9 * fade);
      _star(canvas, p, r, col);
    }
  }

  @override
  bool shouldRepaint(covariant _SparklePainter old) => old.color != color;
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
    final narrow = MediaQuery.sizeOf(context).width < 360;
    return SizedBox(
      width: narrow ? 80 : 96,
      child: AnimatedOpacity(
        opacity: enabled ? 1 : 0.45,
        duration: const Duration(milliseconds: 200),
        child: Pressable(
          semanticLabel: label,
          onTap: enabled ? onTap : null,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: accent.withValues(alpha: 0.18)),
              boxShadow: [
                BoxShadow(
                  color: accent.withValues(alpha: 0.10),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              children: [
                Icon(icon, size: 21, color: accent),
                const SizedBox(height: 3),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: narrow ? 9 : 10,
                    color: MusaColors.navy,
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
    return MusaScaffold(
      title: 'Pengaturan',
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 26),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Reveal(
              index: 0,
              child: _SettingsTile(
                icon: Icons.info_rounded,
                title: 'Tentang MUSA',
                accent: MusaColors.blue,
                onTap: () => Navigator.push(
                  context,
                  musaRoute(const AboutMusaScreen()),
                ),
              ),
            ),
            const SizedBox(height: 15),
            Reveal(
              index: 1,
              child: _SettingsTile(
                icon: Icons.menu_book_rounded,
                title: 'Panduan Penggunaan',
                accent: MusaColors.mintDeep,
                onTap: () => Navigator.push(
                  context,
                  musaRoute(const GuideMusaScreen()),
                ),
              ),
            ),
            const SizedBox(height: 26),
            const Reveal(
              index: 2,
              child: Padding(
                padding: EdgeInsets.only(left: 6, bottom: 10),
                child: Text(
                  'Preferensi',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: MusaColors.textSoft,
                  ),
                ),
              ),
            ),
            Reveal(
              index: 3,
              child: _SwitchTile(
                icon: Icons.play_circle_rounded,
                title: 'Putar suara otomatis',
                subtitle: 'Suara langsung berbunyi saat uang berganti.',
                accent: MusaColors.yellowDeep,
                notifier: MusaSettings.autoPlay,
              ),
            ),
            const SizedBox(height: 13),
            Reveal(
              index: 4,
              child: _SwitchTile(
                icon: Icons.vibration_rounded,
                title: 'Getaran sentuhan',
                subtitle: 'Getaran halus saat menekan tombol.',
                accent: MusaColors.lilacDeep,
                notifier: MusaSettings.haptics,
              ),
            ),
          ],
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
    return Pressable(
      pressedScale: 0.97,
      semanticLabel: title,
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: accent.withValues(alpha: 0.2)),
          boxShadow: [
            BoxShadow(
              color: accent.withValues(alpha: 0.10),
              blurRadius: 14,
              offset: const Offset(0, 6),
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
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.chevron_right_rounded, color: accent, size: 26),
            ),
          ],
        ),
      ),
    );
  }
}

class _SwitchTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color accent;
  final ValueNotifier<bool> notifier;

  const _SwitchTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.accent,
    required this.notifier,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: notifier,
      builder: (context, value, _) {
        return Pressable(
          pressedScale: 0.98,
          semanticLabel: '$title, ${value ? "aktif" : "nonaktif"}',
          onTap: () => notifier.value = !value,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            padding: const EdgeInsets.fromLTRB(16, 14, 12, 14),
            decoration: BoxDecoration(
              color: value
                  ? Color.alphaBlend(accent.withValues(alpha: 0.08), Colors.white)
                  : Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: accent.withValues(alpha: value ? 0.4 : 0.15),
                width: 1.3,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(icon, color: accent, size: 26),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: MusaColors.navy,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          fontSize: 12,
                          height: 1.35,
                          color: MusaColors.textSoft,
                        ),
                      ),
                    ],
                  ),
                ),
                Switch(
                  value: value,
                  onChanged: (v) => notifier.value = v,
                  thumbColor: WidgetStateProperty.all(Colors.white),
                  trackColor: WidgetStateProperty.resolveWith(
                    (states) => states.contains(WidgetState.selected)
                        ? accent
                        : MusaColors.line,
                  ),
                  trackOutlineColor:
                      WidgetStateProperty.all(Colors.transparent),
                ),
              ],
            ),
          ),
        );
      },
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

    return MusaScaffold(
      title: 'Tentang MUSA',
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(18, 8, 18, 25),
        child: Column(
          children: [
            Reveal(
              index: 0,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(20, 22, 20, 21),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFDDF4FF), Colors.white],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: Colors.white, width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: MusaColors.blue.withValues(alpha: 0.14),
                      blurRadius: 22,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Floating(
                      amplitude: 5,
                      child: SizedBox(
                        width: 210,
                        child: musaImage('assets/images/musa_wordmark.PNG'),
                      ),
                    ),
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
            ),
            const SizedBox(height: 14),
            const Reveal(
              index: 1,
              child: _AboutSection(
                icon: Icons.lightbulb_rounded,
                title: 'Tentang aplikasi',
                accent: MusaColors.blue,
                child: Text(
                  'Aplikasi MUSA dirancang dan dikembangkan oleh Mahasiswa Jurusan Pendidikan Khusus FKIP ULM Kelompok 5 Kelas A01 Angkatan 2024 untuk memenuhi tugas Mata Kuliah Augmentative and Alternative Communication (AAC). Aplikasi ini dikembangkan sebagai media bantu berbasis visual dan suara untuk mendukung kemampuan mengenali uang serta berkomunikasi dalam kegiatan transaksi sehari-hari.',
                  style: bodyStyle,
                ),
              ),
            ),
            const SizedBox(height: 13),
            const Reveal(
              index: 2,
              child: _AboutSection(
                icon: Icons.groups_rounded,
                title: 'Tim perancang',
                accent: MusaColors.mintDeep,
                child: Column(
                  children: [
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
            ),
            const SizedBox(height: 13),
            const Reveal(
              index: 3,
              child: _AboutSection(
                icon: Icons.handshake_rounded,
                title: 'Dukungan pengembangan',
                accent: MusaColors.lilacDeep,
                child: Text(
                  'Sabil Ahmad — Mahasiswa UIN Antasari',
                  style: bodyStyle,
                ),
              ),
            ),
            const SizedBox(height: 13),
            const Reveal(
              index: 4,
              child: _AboutSection(
                icon: Icons.shield_rounded,
                title: 'Hak penggunaan',
                accent: MusaColors.yellowDeep,
                child: Text(
                  'Seluruh rancangan, konsep, dan materi aplikasi merupakan bagian dari karya pengembangan untuk keperluan pendidikan. Penggunaan, penyalinan, pendistribusian, atau modifikasi aplikasi di luar tujuan tersebut harus memperoleh persetujuan dari pihak yang berhak.',
                  style: bodyStyle,
                ),
              ),
            ),
            const SizedBox(height: 13),
            Reveal(
              index: 5,
              child: Container(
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
            ),
            const SizedBox(height: 17),
            const Reveal(
              index: 6,
              child: Text(
                '© 2026 MUSA. Seluruh hak cipta dilindungi.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 11, color: MusaColors.textSoft),
              ),
            ),
          ],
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
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: accent.withValues(alpha: 0.16)),
        boxShadow: [
          BoxShadow(
            color: accent.withValues(alpha: 0.08),
            blurRadius: 14,
            offset: const Offset(0, 5),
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
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: MusaColors.navy,
                  ),
                ),
              ),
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
            width: 28,
            height: 28,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: MusaColors.mint,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              number,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: MusaColors.mintDeep,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              name,
              style: const TextStyle(
                fontSize: 14,
                color: MusaColors.textSoft,
              ),
            ),
          ),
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

  void _open(BuildContext context, FeatureType f) {
    Navigator.push(
      context,
      musaRoute(MoneyDetailScreen(nominal: 'Rp500_koin', featureType: f)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MusaScaffold(
      title: 'Panduan Penggunaan',
      accent: MusaColors.mintDeep,
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Reveal(
              index: 0,
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFDDF4FF), Colors.white],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(color: Colors.white, width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: MusaColors.blue.withValues(alpha: 0.14),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Floating(
                      amplitude: 5,
                      child: SizedBox(
                        width: 66,
                        height: 66,
                        child: musaImage('assets/images/musa_face.PNG'),
                      ),
                    ),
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
            ),
            const SizedBox(height: 22),
            Reveal(
              index: 1,
              child: _GuideStep(
                number: '1',
                icon: Icons.payments_rounded,
                title: 'Mengenal Uang',
                description: 'Pilih nominal uang untuk mengenalinya.',
                accent: MusaColors.blue,
                onTap: () => _open(context, FeatureType.mengenal),
              ),
            ),
            const SizedBox(height: 13),
            Reveal(
              index: 2,
              child: _GuideStep(
                number: '2',
                icon: Icons.shopping_bag_rounded,
                title: 'Transaksi Uang',
                description:
                    'Dengarkan contoh kalimat saat MUSA membeli sesuatu.',
                accent: MusaColors.mintDeep,
                onTap: () => _open(context, FeatureType.transaksi),
              ),
            ),
            const SizedBox(height: 13),
            Reveal(
              index: 3,
              child: _GuideStep(
                number: '3',
                icon: Icons.volunteer_activism_rounded,
                title: 'Minta Uang',
                description:
                    'Dengarkan contoh kalimat saat MUSA meminta uang.',
                accent: MusaColors.lilacDeep,
                onTap: () => _open(context, FeatureType.mintaUang),
              ),
            ),
            const SizedBox(height: 13),
            const Reveal(
              index: 4,
              child: _GuideStep(
                number: '4',
                icon: Icons.volume_up_rounded,
                title: 'Dengarkan Suara',
                description: 'Tekan tombol suara untuk memutar audio lagi.',
                accent: MusaColors.yellowDeep,
              ),
            ),
            const SizedBox(height: 13),
            const Reveal(
              index: 5,
              child: _GuideStep(
                number: '5',
                icon: Icons.swipe_rounded,
                title: 'Lihat Uang Lainnya',
                description: 'Geser layar atau gunakan tombol navigasi.',
                accent: MusaColors.coral,
              ),
            ),
          ],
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
  final VoidCallback? onTap;
  const _GuideStep({
    required this.number,
    required this.icon,
    required this.title,
    required this.description,
    required this.accent,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final card = Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: accent.withValues(alpha: 0.18)),
        boxShadow: [
          BoxShadow(
            color: accent.withValues(alpha: 0.09),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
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
                  child: Text(
                    number,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: MusaColors.navy,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 13,
                    height: 1.45,
                    color: MusaColors.textSoft,
                  ),
                ),
              ],
            ),
          ),
          if (onTap != null) ...[
            const SizedBox(width: 6),
            Icon(Icons.chevron_right_rounded, color: accent, size: 26),
          ],
        ],
      ),
    );

    if (onTap == null) return card;
    return Pressable(
      pressedScale: 0.97,
      semanticLabel: title,
      onTap: onTap,
      child: card,
    );
  }
}
