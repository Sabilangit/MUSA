import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/services.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);

  runApp(const MusaApp());
}

// ============================================================
// FEATURE TYPE
// ============================================================

enum FeatureType {
  mengenal,
  transaksi,
  mintaUang,
}

// ============================================================
// APP
// ============================================================

class MusaApp extends StatelessWidget {
  const MusaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MUSA',
      theme: ThemeData(
        fontFamily: 'Fredoka',
      ),
      home: const HomeScreen(),
    );
  }
}

// ============================================================
// HOME SCREEN
// ============================================================

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEAF7FF),
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    const SizedBox(height: 10),

                    // LOGO MUSA
                    Image.asset(
                      'assets/images/musa_wordmark.PNG',
                      width: 300,
                      fit: BoxFit.contain,
                    ),

                    const SizedBox(height: 40),

                    // ==================================================
                    // KARAKTER MUSA
                    // ==================================================

                    SizedBox(
                      height: 180,
                      child: OverflowBox(
                        maxWidth: double.infinity,
                        alignment: Alignment.center,
                        child: Image.asset(
                          'assets/images/musa_character.PNG',
                          width: 450,
                          height: 225,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),

                    Transform.translate(
                      offset: const Offset(0, -8),
                      child: _menuCard(
                        context: context,
                        title: 'Mengenal Uang',
                        image: 'assets/images/mengenal_icon.PNG',
                        color: const Color(0xFFF8FDFF),
                        featureType: FeatureType.mengenal,
                      ),
                    ),

                    const SizedBox(height: 10),

                    // ==================================================
                    // TRANSAKSI UANG
                    // ==================================================

                    _menuCard(
                      context: context,
                      title: 'Transaksi Uang',
                      image: 'assets/images/transaksi_icon.PNG',
                      color: const Color(0xFFF5FAFF),
                      featureType: FeatureType.transaksi,
                    ),

                    const SizedBox(height: 18),

                    // ==================================================
                    // MINTA UANG
                    // ==================================================

                    _menuCard(
                      context: context,
                      title: 'Minta Uang',
                      image: 'assets/images/minta_icon.PNG',
                      color: const Color(0xFFF7FBFF),
                      featureType: FeatureType.mintaUang,
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),

            // ==================================================
            // SETTINGS
            // ==================================================

            Positioned(
              top: 5,
              right: 10,
              child: IconButton(
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const SettingsScreen(),
      ),
    );
  },
  icon: const Icon(
    Icons.settings,
    size: 28,
    color: Color(0xFF245B73),
  ),
),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // MENU CARD
  // ==========================================================

  Widget _menuCard({
    required BuildContext context,
    required String title,
    required String image,
    required Color color,
    required FeatureType featureType,
  }) {
    return MenuCard(
      title: title,
      image: image,
      color: color,
      featureType: featureType,
    );
  }
}

// ============================================================
// MENU CARD DENGAN EFEK TEKAN
// ============================================================

class MenuCard extends StatefulWidget {
  final String title;
  final String image;
  final Color color;
  final FeatureType featureType;

  const MenuCard({
    super.key,
    required this.title,
    required this.image,
    required this.color,
    required this.featureType,
  });

  @override
  State<MenuCard> createState() => _MenuCardState();
}

class _MenuCardState extends State<MenuCard> {
  bool _isPressed = false;

  void _setPressed(bool value) {
    setState(() {
      _isPressed = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: _isPressed ? 0.97 : 1.0,
      duration: const Duration(milliseconds: 100),
      curve: Curves.easeOut,
      child: SizedBox(
        width: double.infinity,
        height: 115,
        child: Card(
          margin: EdgeInsets.zero,
          color: widget.color,
          elevation: _isPressed ? 1 : 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
          child: GestureDetector(
            onTapDown: (_) => _setPressed(true),
            onTapUp: (_) => _setPressed(false),
            onTapCancel: () => _setPressed(false),
            onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => MoneyDetailScreen(
        nominal: 'Rp1.000',
        featureType: widget.featureType,
      ),
    ),
  );
},
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Image.asset(
                    widget.image,
                    width: 115,
                    height: 105,
                    fit: BoxFit.contain,
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: Text(
                    widget.title,
                    style: const TextStyle(
                      fontFamily: 'Fredoka',
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF245B73),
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
}

// ============================================================
// MONEY SELECTION SCREEN
// ============================================================

class MoneySelectionScreen extends StatelessWidget {
  final FeatureType featureType;

  const MoneySelectionScreen({
    super.key,
    required this.featureType,
  });

  String get pageTitle {
    switch (featureType) {
      case FeatureType.mengenal:
        return 'Mengenal Uang';

      case FeatureType.transaksi:
        return 'Transaksi Uang';

      case FeatureType.mintaUang:
        return 'Minta Uang';
    }
  }

  String get instruction {
    switch (featureType) {
      case FeatureType.mengenal:
        return 'Pilih gambar uang untuk mendengar nominalnya.';

      case FeatureType.transaksi:
        return 'Pilih gambar uang yang ingin digunakan untuk transaksi.';

      case FeatureType.mintaUang:
        return 'Pilih gambar uang yang ingin diminta.';
    }
  }

  Color get backgroundColor {
    switch (featureType) {
      case FeatureType.mengenal:
        return const Color(0xFFEAF7FF);

      case FeatureType.transaksi:
        return const Color(0xFFE3F2FD);

      case FeatureType.mintaUang:
        return const Color(0xFFE8F5FF);
    }
  }

  Color get appBarColor {
    switch (featureType) {
      case FeatureType.mengenal:
        return const Color(0xFF4DB6E8);

      case FeatureType.transaksi:
        return const Color(0xFF42A5F5);

      case FeatureType.mintaUang:
        return const Color(0xFF5C8DFF);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      // ========================================================
      // APP BAR
      // ========================================================

      appBar: AppBar(
        backgroundColor: appBarColor,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: Text(
          pageTitle,
          style: const TextStyle(
            fontFamily: 'Fredoka',
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      // ========================================================
      // BODY
      // ========================================================

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              instruction,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: 'Fredoka',
                fontSize: 18,
                color: Color(0xFF245B73),
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                children: [
                  moneyCard(context, 'Rp1.000'),
                  moneyCard(context, 'Rp2.000'),
                  moneyCard(context, 'Rp5.000'),
                  moneyCard(context, 'Rp10.000'),
                  moneyCard(context, 'Rp20.000'),
                  moneyCard(context, 'Rp50.000'),
                  moneyCard(context, 'Rp100.000'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // MONEY CARD
  // ==========================================================

  Widget moneyCard(
    BuildContext context,
    String nominal,
  ) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MoneyDetailScreen(
              nominal: nominal,
              featureType: featureType,
            ),
          ),
        );
      },
      child: Card(
        elevation: 3,
        color: featureType == FeatureType.mengenal
            ? const Color(0xFFF8FDFF)
            : featureType == FeatureType.transaksi
                ? const Color(0xFFF5FAFF)
                : const Color(0xFFF7FBFF),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                nominal,
                style: const TextStyle(
                  fontFamily: 'Fredoka',
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF245B73),
                ),
              ),

              const SizedBox(height: 8),

              Image.asset(
                'assets/images/${nominal.replaceAll('.', '').replaceAll('Rp', '')}.jfif',
                height: 70,
                fit: BoxFit.contain,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================
// MONEY DETAIL SCREEN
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
  // ==========================================================
  // DAFTAR NOMINAL
  // ==========================================================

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
  double pageOffset = 0.0;

  @override
  void initState() {
    super.initState();

    // Cari posisi nominal yang sedang dibuka
    currentIndex = 0;

    _pageController = PageController(
      initialPage: currentIndex,
    );
  }

  @override
void dispose() {
  _pageController.dispose();
  _audioPlayer.dispose();
  super.dispose();
}

  // ==========================================================
  // NAMA UANG
  // ==========================================================

  String getMoneyName(String nominal) {
    switch (nominal) {
      case 'Rp500_koin':
  return 'Lima ratus rupiah';

case 'Rp1.000_koin':
  return 'Seribu rupiah';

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

  // ==========================================================
  // KALIMAT MUSA
  // ==========================================================

  String getSentence(String nominal) {
  final String angka =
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
  String uang;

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
  await _audioPlayer.stop();

  await _audioPlayer.play(
    AssetSource(getAudioPath(nominal)),
  );
}
  // ==========================================================
  // WARNA APP BAR
  // ==========================================================

  Color get appBarColor {
    switch (widget.featureType) {
      case FeatureType.mengenal:
        return const Color(0xFF4DB6E8);

      case FeatureType.transaksi:
        return const Color(0xFF42A5F5);

      case FeatureType.mintaUang:
        return const Color(0xFF5C8DFF);
    }
  }

  // ==========================================================
  // WARNA BACKGROUND
  // ==========================================================

  Color get backgroundColor {
    switch (widget.featureType) {
      case FeatureType.mengenal:
        return const Color(0xFFEAF7FF);

      case FeatureType.transaksi:
        return const Color(0xFFE3F2FD);

      case FeatureType.mintaUang:
        return const Color(0xFFE8F5FF);
    }
  }

  // ==========================================================
  // JUDUL APP BAR
  // ==========================================================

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

  // ==========================================================
  // BUILD
  // ==========================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      // ========================================================
      // APP BAR
      // ========================================================

      appBar: AppBar(
        backgroundColor: appBarColor,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: Text(
          featureTitle,
          style: const TextStyle(
            fontFamily: 'Fredoka',
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      // ========================================================
      // BODY
      // ========================================================

      body: PageView.builder(
        controller: _pageController,
        itemCount: nominals.length,

        onPageChanged: (index) {
          setState(() {
            currentIndex = index;
          });
        },

        itemBuilder: (context, index) {
          final String nominal = nominals[index];

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const SizedBox(height: 20),

                  // ==================================================
                  // GAMBAR UANG
                  // ==================================================

                  Container(
  width: double.infinity,
  height: 230,
  padding: const EdgeInsets.all(15),
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(25),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withValues(alpha: 0.05),
        blurRadius: 8,
        offset: const Offset(0, 3),
      ),
    ],
  ),
  child: Image.asset(
    nominal == 'Rp500_koin'
        ? 'assets/images/500_koin.PNG'
        : nominal == 'Rp1.000_koin'
            ? 'assets/images/1000_koin.PNG'
            : 'assets/images/${nominal.replaceAll('.', '').replaceAll('Rp', '')}.jfif',
    fit: BoxFit.contain,
  ),
),

                  const SizedBox(height: 18),

Text(
  getDisplayNominal(nominal),
  textAlign: TextAlign.center,
  style: const TextStyle(
    fontFamily: 'Fredoka',
    fontSize: 38,
    fontWeight: FontWeight.bold,
    color: Color(0xFF245B73),
  ),
),

const SizedBox(height: 2),

Text(
  getMoneyName(nominal),
  textAlign: TextAlign.center,
  style: const TextStyle(
    fontFamily: 'Fredoka',
    fontSize: 20,
    fontWeight: FontWeight.w500,
    color: Color(0xFF4D7485),
  ),
),

const SizedBox(height: 20),

                  // ==================================================
                  // TOMBOL DENGARKAN
                  // ==================================================

                  GestureDetector(
  onTapDown: (_) {
    setState(() {
      _isAudioPressed = true;
    });
  },

  onTapUp: (_) async {
    setState(() {
      _isAudioPressed = false;
    });

    await _playAudio(nominal);
  },

  onTapCancel: () {
    setState(() {
      _isAudioPressed = false;
    });
  },

  child: AnimatedScale(
    scale: _isAudioPressed ? 0.90 : 1.0,
    duration: const Duration(milliseconds: 100),
    curve: Curves.easeOut,

    child: Container(
      width: 70,
      height: 70,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: appBarColor,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),

      child: Image.asset(
        'assets/images/volume_icon.PNG',
        width: 50,
        height: 50,
        fit: BoxFit.contain,
      ),
    ),
  ),
),

                  const SizedBox(height: 30),

                  // ==================================================
                  // KALIMAT MUSA
                  // ==================================================

                  Container(
  width: double.infinity,
  padding: const EdgeInsets.symmetric(
    horizontal: 16,
    vertical: 14,
  ),
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(20),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withValues(alpha: 0.04),
        blurRadius: 8,
        offset: const Offset(0, 3),
      ),
    ],
  ),
  child: Row(
    children: [
      Image.asset(
        'assets/images/musa_face.PNG',
        width: 62,
        height: 62,
        fit: BoxFit.contain,
      ),

      const SizedBox(width: 12),

      Expanded(
        child: Text(
          getSentence(nominal),
          style: const TextStyle(
            fontFamily: 'Fredoka',
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF245B73),
          ),
        ),
      ),
    ],
  ),
),

                  const SizedBox(height: 20),

Container(
  padding: const EdgeInsets.symmetric(
    horizontal: 12,
    vertical: 5,
  ),
  decoration: BoxDecoration(
    color: appBarColor.withValues(alpha: 0.12),
    borderRadius: BorderRadius.circular(20),
  ),
  child: Text(
    '${currentIndex + 1} / ${nominals.length}',
    style: const TextStyle(
      fontFamily: 'Fredoka',
      fontSize: 13,
      fontWeight: FontWeight.bold,
      color: Color(0xFF245B73),
    ),
  ),
),

const SizedBox(height: 8),
                  // ==================================================
                  // PETUNJUK SWIPE
                  // ==================================================

                  Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    if (currentIndex > 0)
      const Text(
        '←',
        style: TextStyle(
          fontSize: 18,
          color: Color(0xFF6C8A99),
          fontWeight: FontWeight.bold,
        ),
      ),

    const SizedBox(width: 6),

    Text(
      currentIndex == 0
          ? 'Geser untuk melihat uang lainnya'
          : currentIndex == nominals.length - 1
              ? 'Geser untuk kembali'
              : 'Geser untuk melihat uang lainnya',
      style: const TextStyle(
        fontFamily: 'Fredoka',
        fontSize: 13,
        color: Color(0xFF6C8A99),
      ),
    ),

    const SizedBox(width: 6),

    if (currentIndex < nominals.length - 1)
      const Text(
        '→',
        style: TextStyle(
          fontSize: 18,
          color: Color(0xFF6C8A99),
          fontWeight: FontWeight.bold,
        ),
      ),
  ],
),

                  const SizedBox(height: 15),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEAF7FF),

      appBar: AppBar(
        backgroundColor: const Color(0xFF4DB6E8),
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'Pengaturan',
          style: TextStyle(
            fontFamily: 'Fredoka',
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // =========================
            // TENTANG MUSA
            // =========================
            _settingsMenu(
              icon: Icons.info_outline_rounded,
              title: 'Tentang MUSA',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AboutMusaScreen(),
                  ),
                );
              },
            ),

            const SizedBox(height: 15),

            // =========================
            // PANDUAN PENGGUNAAN
            // =========================
            _settingsMenu(
              icon: Icons.menu_book_rounded,
              title: 'Panduan Penggunaan',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const GuideMusaScreen(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _settingsMenu({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF7FF),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(
                  icon,
                  size: 28,
                  color: const Color(0xFF4DB6E8),
                ),
              ),

              const SizedBox(width: 15),

              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'Fredoka',
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF245B73),
                  ),
                ),
              ),

              const Icon(
                Icons.chevron_right_rounded,
                size: 30,
                color: Color(0xFF9ACFE5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
class AboutMusaScreen extends StatelessWidget {
  const AboutMusaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const textStyle = TextStyle(
      fontFamily: 'Fredoka',
      fontSize: 14,
      height: 1.5,
      color: Color(0xFF245B73),
    );

    const headingStyle = TextStyle(
      fontFamily: 'Fredoka',
      fontSize: 16,
      fontWeight: FontWeight.bold,
      color: Color(0xFF245B73),
    );

    return Scaffold(
      backgroundColor: const Color(0xFFEAF7FF),
      appBar: AppBar(
        backgroundColor: const Color(0xFF4DB6E8),
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'Tentang MUSA',
          style: TextStyle(
            fontFamily: 'Fredoka',
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Column(
                  children: [
                    Image.asset(
                      'assets/images/musa_wordmark.PNG',
                      width: 210,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'MUSA',
                      style: TextStyle(
                        fontFamily: 'Fredoka',
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF245B73),
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Media Uang yang Bersuara',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Fredoka',
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF4DB6E8),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                '© 2026 MUSA (Media Uang yang Bersuara). Seluruh hak cipta dilindungi.',
                style: textStyle,
              ),
              const SizedBox(height: 14),
              const Text(
                'Aplikasi MUSA dirancang dan dikembangkan oleh Mahasiswa Jurusan Pendidikan Khusus FKIP ULM Kelompok 5 Kelas A01 Angkatan 2024 untuk memenuhi tugas Mata Kuliah Augmentative and Alternative Communication (AAC). Aplikasi ini dikembangkan sebagai media bantu berbasis visual dan suara untuk mendukung kemampuan mengenali uang serta berkomunikasi dalam kegiatan transaksi sehari-hari.',
                style: textStyle,
              ),
              const SizedBox(height: 18),
              const Text('Tim Perancang:', style: headingStyle),
              const SizedBox(height: 6),
              const Text(
                '1. Fanisa Agustina\n'
                '2. Muhammad Erwin Majid\n'
                '3. Najwa Azzahra\n'
                '4. Nazra\n'
                '5. Nisrina Rianti\n'
                '6. Nuryanazwa\n'
                '7. Rizky Firdaus',
                style: textStyle,
              ),
              const SizedBox(height: 18),
              const Text(
                'Dukungan Pengembangan Aplikasi:',
                style: headingStyle,
              ),
              const SizedBox(height: 6),
              const Text(
                'Sabil Ahmad — Mahasiswa UIN Antasari',
                style: textStyle,
              ),
              const SizedBox(height: 18),
              const Text(
                'Seluruh rancangan, konsep, dan materi aplikasi merupakan bagian dari karya pengembangan untuk keperluan pendidikan. Penggunaan, penyalinan, pendistribusian, atau modifikasi aplikasi di luar tujuan tersebut harus memperoleh persetujuan dari pihak yang berhak.',
                style: textStyle,
              ),
              const SizedBox(height: 14),
              const Text(
                'Karya ini diharapkan dapat menjadi kontribusi dalam pengembangan media komunikasi alternatif yang mendukung kemandirian dan partisipasi pengguna dalam kehidupan sehari-hari.',
                style: textStyle,
              ),
              const SizedBox(height: 20),
              const Center(
                child: Text(
                  'Versi 0.2',
                  style: TextStyle(
                    fontFamily: 'Fredoka',
                    fontSize: 13,
                    color: Colors.grey,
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

class GuideMusaScreen extends StatelessWidget {
  const GuideMusaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEAF7FF),

      appBar: AppBar(
        backgroundColor: const Color(0xFF4DB6E8),
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'Panduan Penggunaan',
          style: TextStyle(
            fontFamily: 'Fredoka',
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _guideCard(
              icon: Icons.payments_rounded,
              title: 'Mengenal Uang',
              description:
                  'Pilih menu Mengenal Uang untuk melihat dan mengenali berbagai nominal uang.',
            ),

            const SizedBox(height: 15),

            _guideCard(
              icon: Icons.shopping_bag_rounded,
              title: 'Transaksi Uang',
              description:
                  'Pilih menu Transaksi Uang untuk melihat contoh kalimat saat MUSA ingin membeli sesuatu.',
            ),

            const SizedBox(height: 15),

            _guideCard(
              icon: Icons.volunteer_activism_rounded,
              title: 'Minta Uang',
              description:
                  'Pilih menu Minta Uang untuk melihat contoh kalimat saat MUSA meminta uang.',
            ),

            const SizedBox(height: 15),

            _guideCard(
              icon: Icons.swipe_rounded,
              title: 'Geser Layar',
              description:
                  'Geser layar ke kiri atau kanan untuk melihat nominal uang lainnya.',
            ),
          ],
        ),
      ),
    );
  }

  Widget _guideCard({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: const Color(0xFFEAF7FF),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Icon(
              icon,
              size: 28,
              color: const Color(0xFF4DB6E8),
            ),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'Fredoka',
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF245B73),
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  description,
                  style: const TextStyle(
                    fontFamily: 'Fredoka',
                    fontSize: 15,
                    color: Color(0xFF4D7180),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}