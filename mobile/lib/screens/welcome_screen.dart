import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.6, curve: Curves.easeIn),
      ),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.8, curve: Curves.easeOutCubic),
      ),
    );

    _controller.forward();

    // Check for auto login
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<AuthProvider>(context, listen: false)
          .tryAutoLogin()
          .then((success) {
        if (success) {
          final role =
              Provider.of<AuthProvider>(context, listen: false).user?.role;
          if (role == 'admin') {
            Navigator.pushReplacementNamed(context, '/home-admin');
          } else if (role == 'officer') {
            Navigator.pushReplacementNamed(context, '/home-officer');
          } else {
            Navigator.pushReplacementNamed(context, '/home');
          }
        }
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFE8F5E9),
              Color(0xFFC8E6C9),
              Color(0xFFA5D6A7),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32.0),
            child: Column(
              children: [
                const Spacer(flex: 2),

                // Animated Logo Section
                FadeTransition(
                  opacity: _fadeAnimation,
                  child: SlideTransition(
                    position: _slideAnimation,
                    child: Column(
                      children: [
                        // Logo dengan gambar asli (fallback ke custom painter)
                        Container(
                          width: 180,
                          height: 180,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF4CAF50).withOpacity(0.3),
                                blurRadius: 30,
                                spreadRadius: 10,
                              ),
                              BoxShadow(
                                color: Colors.white.withOpacity(0.8),
                                blurRadius: 15,
                                spreadRadius: 5,
                              ),
                            ],
                          ),
                          child: ClipOval(
                            child: Image.asset(
                              'assets/images/logo.png',
                              width: 180,
                              height: 180,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                // Fallback ke custom painter jika gambar tidak ada
                                return CustomPaint(
                                  painter: JagaLingkunganLogoPainter(),
                                  size: const Size(180, 180),
                                );
                              },
                            ),
                          ),
                        ),
                        const SizedBox(height: 32),

                        // App Title with gradient
                        ShaderMask(
                          shaderCallback: (bounds) => const LinearGradient(
                            colors: [
                              Color(0xFF1B5E20),
                              Color(0xFF2E7D32),
                              Color(0xFF4CAF50),
                            ],
                          ).createShader(bounds),
                          child: const Text(
                            'Jaga Lingkungan',
                            style: TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              letterSpacing: 1.2,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Subtitle
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.3),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            '🌱 Laporkan dan Jaga Bersama 🌍',
                            style: TextStyle(
                              fontSize: 16,
                              color: Color(0xFF1B5E20),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const Spacer(flex: 3),

                // Buttons
                FadeTransition(
                  opacity: _fadeAnimation,
                  child: Column(
                    children: [
                      _buildModernButton(
                        context,
                        'Login Warga',
                        Icons.person_outline,
                        const LinearGradient(
                          colors: [Color(0xFF66BB6A), Color(0xFF4CAF50)],
                        ),
                        () => Navigator.pushNamed(context, '/login'),
                      ),
                      const SizedBox(height: 16),
                      _buildModernButton(
                        context,
                        'Login Petugas',
                        Icons.badge_outlined,
                        const LinearGradient(
                          colors: [Color(0xFF4CAF50), Color(0xFF388E3C)],
                        ),
                        () => Navigator.pushNamed(context, '/login-officer'),
                      ),
                      const SizedBox(height: 16),
                      _buildModernButton(
                        context,
                        'Login Admin',
                        Icons.admin_panel_settings_outlined,
                        const LinearGradient(
                          colors: [Color(0xFF388E3C), Color(0xFF2E7D32)],
                        ),
                        () => Navigator.pushNamed(context, '/login-admin'),
                      ),
                    ],
                  ),
                ),

                const Spacer(flex: 2),

                // Footer
                FadeTransition(
                  opacity: _fadeAnimation,
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.verified_user,
                              color: Color(0xFF1B5E20),
                              size: 20,
                            ),
                            SizedBox(width: 8),
                            Text(
                              'Aman & Terpercaya',
                              style: TextStyle(
                                color: Color(0xFF1B5E20),
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildModernButton(
    BuildContext context,
    String text,
    IconData icon,
    Gradient gradient,
    VoidCallback onPressed,
  ) {
    return Container(
      width: double.infinity,
      height: 65,
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(35),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF2E7D32).withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(35),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    icon,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                Text(
                  text,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 0.5,
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.arrow_forward,
                    color: Colors.white,
                    size: 20,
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

// Custom Painter untuk Logo Jaga Lingkungan
class JagaLingkunganLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    // Background circle putih
    final bgPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, size.width / 2, bgPaint);

    // Stem (batang) - dark green
    final stemPaint = Paint()
      ..color = const Color(0xFF2D5016)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;

    final stemPath = Path();
    stemPath.moveTo(center.dx, center.dy + 20);
    stemPath.quadraticBezierTo(
      center.dx - 5,
      center.dy,
      center.dx,
      center.dy - 25,
    );
    canvas.drawPath(stemPath, stemPaint);

    // Left leaves (daun kiri) - gradient green
    _drawLeaf(
        canvas, center.dx - 25, center.dy - 15, -30, const Color(0xFF6B8E23));
    _drawLeaf(
        canvas, center.dx - 30, center.dy - 5, -25, const Color(0xFF556B2F));
    _drawLeaf(
        canvas, center.dx - 35, center.dy + 5, -20, const Color(0xFF3D5016));

    // Right leaves (daun kanan) - gradient green
    _drawLeaf(
        canvas, center.dx + 25, center.dy - 15, 30, const Color(0xFF7CB342));
    _drawLeaf(
        canvas, center.dx + 30, center.dy - 5, 25, const Color(0xFF689F38));
    _drawLeaf(
        canvas, center.dx + 35, center.dy + 5, 20, const Color(0xFF558B2F));

    // Top leaves (daun atas)
    _drawLeaf(
        canvas, center.dx - 15, center.dy - 30, -15, const Color(0xFF8BC34A));
    _drawLeaf(
        canvas, center.dx + 15, center.dy - 30, 15, const Color(0xFF9CCC65));

    // Globe (bumi) di tengah
    final globeRadius = 18.0;

    // Globe background - light blue
    final globePaint = Paint()
      ..color = const Color(0xFF64B5F6)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, globeRadius, globePaint);

    // Globe continents - darker blue
    final continentPaint = Paint()
      ..color = const Color(0xFF1976D2)
      ..style = PaintingStyle.fill;

    // Draw simplified continents
    _drawContinent(canvas, center, globeRadius, continentPaint);

    // Globe outline
    final globeOutline = Paint()
      ..color = const Color(0xFF1565C0)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawCircle(center, globeRadius, globeOutline);

    // Globe latitude lines
    final latitudePaint = Paint()
      ..color = Colors.white.withOpacity(0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    canvas.drawLine(
      Offset(center.dx - globeRadius, center.dy),
      Offset(center.dx + globeRadius, center.dy),
      latitudePaint,
    );

    // Globe longitude curve
    final longitudePath = Path();
    longitudePath.moveTo(center.dx, center.dy - globeRadius);
    longitudePath.quadraticBezierTo(
      center.dx + 8,
      center.dy,
      center.dx,
      center.dy + globeRadius,
    );
    canvas.drawPath(longitudePath, latitudePaint);
  }

  void _drawLeaf(Canvas canvas, double x, double y, double angle, Color color) {
    final leafPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final leafPath = Path();

    canvas.save();
    canvas.translate(x, y);
    canvas.rotate(angle * 3.14159 / 180);

    // Leaf shape
    leafPath.moveTo(0, 0);
    leafPath.quadraticBezierTo(8, -5, 15, 0);
    leafPath.quadraticBezierTo(8, 5, 0, 0);

    canvas.drawPath(leafPath, leafPaint);

    // Leaf vein
    final veinPaint = Paint()
      ..color = Colors.white.withOpacity(0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    canvas.drawLine(
      const Offset(0, 0),
      const Offset(12, 0),
      veinPaint,
    );

    canvas.restore();
  }

  void _drawContinent(
      Canvas canvas, Offset center, double radius, Paint paint) {
    // Simplified continent shapes
    final continent1 = Path();
    continent1.moveTo(center.dx - 8, center.dy - 5);
    continent1.lineTo(center.dx - 3, center.dy - 8);
    continent1.lineTo(center.dx + 2, center.dy - 6);
    continent1.lineTo(center.dx + 5, center.dy - 2);
    continent1.lineTo(center.dx + 3, center.dy + 3);
    continent1.lineTo(center.dx - 2, center.dy + 5);
    continent1.lineTo(center.dx - 6, center.dy + 2);
    continent1.close();
    canvas.drawPath(continent1, paint);

    // Second continent
    final continent2 = Path();
    continent2.moveTo(center.dx + 6, center.dy - 8);
    continent2.lineTo(center.dx + 10, center.dy - 5);
    continent2.lineTo(center.dx + 8, center.dy - 2);
    continent2.lineTo(center.dx + 6, center.dy - 4);
    continent2.close();
    canvas.drawPath(continent2, paint);

    // Third continent
    final continent3 = Path();
    continent3.moveTo(center.dx - 10, center.dy + 3);
    continent3.lineTo(center.dx - 7, center.dy + 6);
    continent3.lineTo(center.dx - 4, center.dy + 8);
    continent3.lineTo(center.dx - 8, center.dy + 7);
    continent3.close();
    canvas.drawPath(continent3, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
