import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Md Noor-Alom Siddik — Portfolio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        // base color won't matter much because we use gradient background
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurpleAccent),
        textTheme: const TextTheme(
          headlineLarge: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
          titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          bodyLarge: TextStyle(fontSize: 16),
        ),
      ),
      home: const PortfolioPage(),
    );
  }
}

class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage>
    with SingleTickerProviderStateMixin {
  final String email = 'mailto:non377938@gmail.com';
  final String phone = 'tel:+8801707418534';
  final String github = 'https://github.com/nooralom1';
  final String linkedin = 'https://linkedin.com/in/md-noor-459b3a356';
  final String resumeUrl = ''; // put resume download url if hosted

  final ScrollController _scrollController = ScrollController();
  late final AnimationController _floatController;

  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _floatController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _open(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      if (kDebugMode) print('Could not open $url');
    }
  }

  void _scrollToSection(double offset) {
    _scrollController.animateTo(
      offset,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
    );
  }

  // small helper for hover scale
  Widget _hoverScale({required Widget child, double scale = 1.04}) {
    return _HoverScale(child: child, scale: scale);
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isDesktop = width >= 900;
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        backgroundColor: Colors.transparent,
        centerTitle: false,
        title: const Text('Md Noor-Alom Siddik'),
        actions: [
          if (isDesktop) ...[
            TextButton(
              onPressed: () => _scrollToSection(380),
              child: const Text('About'),
            ),
            TextButton(
              onPressed: () => _scrollToSection(820),
              child: const Text('Skills'),
            ),
            TextButton(
              onPressed: () => _scrollToSection(1180),
              child: const Text('Projects'),
            ),
            TextButton(
              onPressed: () => _scrollToSection(1700),
              child: const Text('Contact'),
            ),
            IconButton(
              onPressed: () => _open(github),
              icon: const Icon(Icons.code),
            ),
            const SizedBox(width: 8),
          ] else
            IconButton(
              onPressed: () => _showMobileMenu(context),
              icon: const Icon(Icons.menu),
            ),
        ],
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF4F46E5), // purple
              Color(0xFF06B6D4), // teal-blue
            ],
            stops: [0.0, 1.0],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            controller: _scrollController,
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1100),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 28,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // HERO (big, animated)
                      SizedBox(height: 12),
                      _buildAnimatedHero(isDesktop),
                      const SizedBox(height: 36),
                      // ABOUT
                      _sectionTitle('About'),
                      const SizedBox(height: 12),
                      _about(isDesktop),
                      const SizedBox(height: 28),
                      // SKILLS
                      _sectionTitle('Skills'),
                      const SizedBox(height: 12),
                      _skills(),
                      const SizedBox(height: 28),
                      // PROJECTS
                      _sectionTitle('Projects'),
                      const SizedBox(height: 12),
                      _projects(context),
                      const SizedBox(height: 28),
                      // CTA
                      _cta(context),
                      const SizedBox(height: 32),
                      // CONTACT
                      _sectionTitle('Contact'),
                      const SizedBox(height: 12),
                      _contact(context),
                      const SizedBox(height: 24),
                      _footer(context),
                      const SizedBox(height: 48),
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

  Widget _buildAnimatedHero(bool isDesktop) {
    final theme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        // card with faint glassy look
        color: Colors.white.withOpacity(0.06),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
        boxShadow: [
          BoxShadow(
            offset: const Offset(0, 10),
            blurRadius: 30,
            color: Colors.black.withOpacity(0.25),
          ),
        ],
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Floating icons (positioned)
          Positioned(
                top: -30,
                left: -10,
                child: _floatingIcon(
                  icon: Icons.flutter_dash,
                  label: 'Flutter',
                  delay: 0.ms,
                ),
              )
              .animate()
              .fadeIn(delay: 100.ms)
              .moveY(begin: -6, end: 6)
              .then()
              .moveY(begin: 6, end: -6),
          // .repeat(),
          Positioned(
                top: -18,
                right: -20,
                child: _floatingIcon(
                  icon: Icons.fireplace,
                  label: 'Firebase',
                  delay: 300.ms,
                ),
              )
              .animate()
              .fadeIn(delay: 250.ms)
              .moveX(begin: 0, end: 6)
              .then()
              .moveX(begin: 6, end: -6),
          // .repeat(),
          Positioned(
                bottom: -24,
                left: 20,
                child: _floatingIcon(
                  icon: Icons.storage,
                  label: 'SQLite',
                  delay: 600.ms,
                ),
              )
              .animate()
              .fadeIn(delay: 400.ms)
              .moveY(begin: 0, end: -6)
              .then()
              .moveY(begin: -6, end: 6),
          // .repeat(),
          Positioned(
                bottom: -28,
                right: 40,
                child: _floatingIcon(
                  icon: Icons.code,
                  label: 'Git',
                  delay: 900.ms,
                ),
              )
              .animate()
              .fadeIn(delay: 600.ms)
              .moveX(begin: -6, end: 6)
              .then()
              .moveX(begin: 6, end: -6),
          // .repeat(),

          // Main content row/column
          isDesktop
              ? Row(
                  children: [
                    // Left text
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // small badge
                          Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xFF7C3AED),
                                      Color(0xFF06B6D4),
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(30),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.2),
                                      blurRadius: 8,
                                    ),
                                  ],
                                ),
                                child: const Text(
                                  'Flutter • Mobile • Web',
                                  style: TextStyle(color: Colors.white),
                                ),
                              )
                              .animate()
                              .fadeIn(delay: 200.ms)
                              .scale(delay: 200.ms),
                          const SizedBox(height: 18),
                          Text(
                            'Md Noor-Alom Siddik',
                            style: theme.headlineLarge?.copyWith(
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              DefaultTextStyle(
                                style: const TextStyle(
                                  fontSize: 18.0,
                                  color: Colors.white70,
                                ),
                                child: AnimatedTextKit(
                                  // isRepeatingCursor: true,
                                  repeatForever: true,
                                  animatedTexts: [
                                    TypewriterAnimatedText(
                                      'Flutter Developer, Cross-platform apps',
                                      speed: const Duration(milliseconds: 50),
                                    ),
                                    TypewriterAnimatedText(
                                      'Clean architecture • Performance • UX',
                                      speed: const Duration(milliseconds: 50),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              // small waving hand
                              const Text(
                                '👋',
                                style: TextStyle(fontSize: 22),
                              ).animate().shake(delay: 400.ms),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Text(
                                'I build pixel-perfect, responsive Flutter apps for Android, iOS and Web. Experienced with Firebase, SQLite and state management (GetX, Provider).',
                                style: theme.bodyLarge?.copyWith(
                                  color: Colors.white70,
                                ),
                              )
                              .animate()
                              .fadeIn(delay: 600.ms)
                              .slideY(begin: 8, end: 0, delay: 600.ms),
                          const SizedBox(height: 18),
                          Row(
                            children: [
                              _gradientButton(
                                'View Projects',
                                onPressed: () => _scrollToSection(1180),
                              ),
                              const SizedBox(width: 12),
                              _outlineGlowButton(
                                'Contact',
                                onPressed: () => _open(email),
                              ),
                            ],
                          ).animate().fadeIn(delay: 900.ms),
                        ],
                      ),
                    ),

                    const SizedBox(width: 18),

                    // Right profile / card
                    _hoverScale(
                          scale: 1.03,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: Container(
                              width: 180,
                              height: 220,
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xFF7C3AED),
                                    Color(0xFF06B6D4),
                                  ],
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.35),
                                    blurRadius: 18,
                                  ),
                                ],
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Stack(
                                children: [
                                  // placeholder profile image - replace with your image
                                  Positioned.fill(
                                    child: Image.network(
                                      'https://via.placeholder.com/420x520.png?text=Noor+Alom',
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  // overlay
                                  Positioned(
                                    left: 12,
                                    bottom: 12,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        const Text(
                                          'Md Noor-Alom',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(height: 6),
                                        Row(
                                          children: [
                                            IconButton(
                                              onPressed: () => _open(github),
                                              icon: const Icon(
                                                Icons.code,
                                                color: Colors.white,
                                              ),
                                            ),
                                            IconButton(
                                              onPressed: () => _open(linkedin),
                                              icon: const Icon(
                                                Icons.link_rounded,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        )
                        .animate()
                        .fadeIn(delay: 700.ms)
                        .slideX(begin: 40, end: 0, delay: 700.ms),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Md Noor-Alom Siddik',
                      style: theme.headlineLarge?.copyWith(color: Colors.white),
                    ),
                    const SizedBox(height: 8),
                    DefaultTextStyle(
                      style: const TextStyle(
                        fontSize: 16.0,
                        color: Colors.white70,
                      ),
                      child: AnimatedTextKit(
                        // isRepeatingCursor: true,
                        repeatForever: true,
                        animatedTexts: [
                          TypewriterAnimatedText(
                            'Flutter Developer, Cross-platform apps',
                            speed: const Duration(milliseconds: 50),
                          ),
                          TypewriterAnimatedText(
                            'Clean architecture • Performance • UX',
                            speed: const Duration(milliseconds: 50),
                          ),
                        ],
                      ),
                    ).animate().fadeIn(delay: 200.ms),
                    const SizedBox(height: 12),
                    Text(
                      'I build pixel-perfect, responsive Flutter apps for Android, iOS and Web. Experienced with Firebase, SQLite and state management (GetX, Provider).',
                      style: theme.bodyLarge?.copyWith(color: Colors.white70),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        _gradientButton(
                          'View Projects',
                          onPressed: () => _scrollToSection(1180),
                        ),
                        const SizedBox(width: 10),
                        _outlineGlowButton(
                          'Contact',
                          onPressed: () => _open(email),
                        ),
                      ],
                    ).animate().fadeIn(delay: 400.ms),
                    const SizedBox(height: 16),
                    Center(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(14),
                        child: SizedBox(
                          width: 160,
                          height: 160,
                          child: Image.network(
                            'https://via.placeholder.com/320x320.png?text=Noor+Alom',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
        ],
      ),
    );
  }

  Widget _floatingIcon({
    required IconData icon,
    required String label,
    required Duration delay,
  }) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.12),
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.18), blurRadius: 8),
            ],
            border: Border.all(color: Colors.white.withOpacity(0.06)),
          ),
          child: Icon(icon, color: Colors.white, size: 28),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 11),
        ),
      ],
    );
  }

  Widget _sectionTitle(String title) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Text(
      title,
      style: const TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    ),
  );

  Widget _about(bool isDesktop) {
    return LayoutBuilder(
      builder: (context, c) {
        if (isDesktop) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 3,
                child: Card(
                  color: Colors.white.withOpacity(0.06),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      'Flutter Developer with 1.5+ years of hands-on experience building responsive and scalable apps using Flutter and Dart. Passionate about clean architecture, state management, and performance optimization. Fast learner with a keen interest in new Flutter features.',
                      style: Theme.of(
                        context,
                      ).textTheme.bodyLarge?.copyWith(color: Colors.white70),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                flex: 1,
                child: Card(
                  color: Colors.white.withOpacity(0.04),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Education',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Diploma Engineering — Dinajpur Polytechnic Institute\nGPA: 3.71',
                          style: TextStyle(color: Colors.white70),
                        ),
                        SizedBox(height: 12),
                        Text(
                          'SSC — Muradpur High School\nGPA: 4.96',
                          style: TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ).animate().fadeIn();
        } else {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                color: Colors.white.withOpacity(0.06),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    'Flutter Developer with 1.5+ years of hands-on experience building responsive and scalable apps using Flutter and Dart. Passionate about clean architecture, state management, and performance optimization. Fast learner with a keen interest in new Flutter features.',
                    style: Theme.of(
                      context,
                    ).textTheme.bodyLarge?.copyWith(color: Colors.white70),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Card(
                color: Colors.white.withOpacity(0.04),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Education',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Diploma Engineering — Dinajpur Polytechnic Institute\nGPA: 3.71',
                        style: TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ).animate().fadeIn();
        }
      },
    );
  }

  Widget _skills() {
    final skills = [
      'Flutter',
      'Dart',
      'GetX',
      'Provider',
      'Firebase',
      'SQLite',
      'REST APIs',
      'Socket.IO',
      'Git',
      'Maps',
      'Payments',
    ];

    return Wrap(
      spacing: 12,
      runSpacing: 10,
      children: skills.map((s) {
        return MouseRegion(
          cursor: SystemMouseCursors.click,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF7C3AED), Color(0xFF06B6D4)],
              ),
              borderRadius: BorderRadius.circular(999),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.25), blurRadius: 8),
              ],
            ),
            child: Text(s, style: const TextStyle(color: Colors.white)),
          ).animate().fadeIn(delay: 100.ms).scale(delay: 200.ms),
        );
      }).toList(),
    );
  }

  Widget _projects(BuildContext context) {
    final projects = [
      {
        'title': 'Beestera Soccer App',
        'desc':
            'Built with Flutter — UI, API integration, performance improvements. Available on App Store & Play Store.',
      },
      {
        'title': 'Beestera Also',
        'desc':
            'Flutter release with UX and performance tuning. Play Store app.',
      },
      {
        'title': 'Mekki App (Closed Testing)',
        'desc':
            'Internal app — core features, API integration, Firebase setup.',
      },
    ];

    return Column(
      children: projects.map((p) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: _hoverScale(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.white.withOpacity(0.04),
                    Colors.white.withOpacity(0.02),
                  ],
                ),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.white.withOpacity(0.06)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.25),
                    blurRadius: 12,
                  ),
                ],
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.all(12),
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    'https://via.placeholder.com/160x90.png?text=App',
                    width: 90,
                    fit: BoxFit.cover,
                  ),
                ),
                title: Text(
                  p['title']!,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text(
                  p['desc']!,
                  style: const TextStyle(color: Colors.white70),
                ),
                trailing: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white.withOpacity(0.12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'Store',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ).animate().fadeIn(delay: 200.ms).slideX(begin: 24, end: 0),
          ),
        );
      }).toList(),
    );
  }

  Widget _cta(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF7C3AED), Color(0xFF06B6D4)],
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.28), blurRadius: 12),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'Like what you see? Let\'s build something great together.',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(color: Colors.white),
            ),
          ),
          _glassGlowButton('Contact me', onPressed: () => _open(email)),
        ],
      ),
    ).animate().fadeIn(delay: 200.ms);
  }

  Widget _contact(BuildContext context) {
    return Card(
      color: Colors.white.withOpacity(0.04),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.email, color: Colors.white70),
              title: const Text('Email', style: TextStyle(color: Colors.white)),
              subtitle: const Text(
                'non377938@gmail.com',
                style: TextStyle(color: Colors.white70),
              ),
              onTap: () => _open('mailto:non377938@gmail.com'),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.phone, color: Colors.white70),
              title: const Text('Phone', style: TextStyle(color: Colors.white)),
              subtitle: const Text(
                '+8801707418534',
                style: TextStyle(color: Colors.white70),
              ),
              onTap: () => _open('tel:+8801707418534'),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.code, color: Colors.white70),
              title: const Text(
                'GitHub',
                style: TextStyle(color: Colors.white),
              ),
              subtitle: const Text(
                'github.com/nooralom1',
                style: TextStyle(color: Colors.white70),
              ),
              onTap: () => _open('https://github.com/nooralom1'),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.link_rounded, color: Colors.white70),
              title: const Text(
                'LinkedIn',
                style: TextStyle(color: Colors.white),
              ),
              subtitle: const Text(
                'linkedin.com/in/md-noor-459b3a356',
                style: TextStyle(color: Colors.white70),
              ),
              onTap: () => _open('https://linkedin.com/in/md-noor-459b3a356'),
            ),
          ],
        ),
      ),
    ).animate().fadeIn();
  }

  Widget _footer(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Text(
            '© ${DateTime.now().year} Md Noor-Alom Siddik',
            style: const TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 12,
            children: [
              TextButton(
                onPressed: () => _open('https://github.com/nooralom1'),
                child: const Text(
                  'GitHub',
                  style: TextStyle(color: Colors.white70),
                ),
              ),
              TextButton(
                onPressed: () =>
                    _open('https://linkedin.com/in/md-noor-459b3a356'),
                child: const Text(
                  'LinkedIn',
                  style: TextStyle(color: Colors.white70),
                ),
              ),
              TextButton(
                onPressed: () => _open('mailto:non377938@gmail.com'),
                child: const Text(
                  'Email',
                  style: TextStyle(color: Colors.white70),
                ),
              ),
            ],
          ),
        ],
      ),
    ).animate().fadeIn();
  }

  void _showMobileMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white.withOpacity(0.04),
      builder: (c) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                title: const Text('About'),
                onTap: () => Navigator.pop(c),
              ),
              ListTile(
                title: const Text('Skills'),
                onTap: () => Navigator.pop(c),
              ),
              ListTile(
                title: const Text('Projects'),
                onTap: () => Navigator.pop(c),
              ),
              ListTile(
                title: const Text('Contact'),
                onTap: () => Navigator.pop(c),
              ),
            ],
          ),
        );
      },
    );
  }

  // Buttons
  Widget _gradientButton(String label, {required VoidCallback onPressed}) {
    return ElevatedButton(
      onPressed: onPressed,
      style:
          ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
            backgroundColor: Colors.transparent,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ).copyWith(
            backgroundColor: MaterialStateProperty.resolveWith(
              (states) => null,
            ),
          ),
      child: Ink(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF7C3AED), Color(0xFF06B6D4)],
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget _outlineGlowButton(String label, {required VoidCallback onPressed}) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        side: BorderSide(color: Colors.white.withOpacity(0.18)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Text(label, style: const TextStyle(color: Colors.white)),
      ),
    ).animate().shake(delay: 300.ms);
  }

  Widget _glassGlowButton(String label, {required VoidCallback onPressed}) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white.withOpacity(0.12),
        elevation: 12,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    ).animate().scale(delay: 100.ms);
  }
}

// small reusable hover-scale widget
class _HoverScale extends StatefulWidget {
  final Widget child;
  final double scale;
  const _HoverScale({required this.child, this.scale = 1.04});

  @override
  State<_HoverScale> createState() => _HoverScaleState();
}

class _HoverScaleState extends State<_HoverScale> {
  bool _hover = false;
  @override
  Widget build(BuildContext context) {
    final s = _hover ? widget.scale : 1.0;
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedScale(
        scale: s,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        child: widget.child,
      ),
    );
  }
}
