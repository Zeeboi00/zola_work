import 'dart:ui';
import 'package:flutter/material.dart';

enum AuthIdentifierType { username, phone }

class AuthGatewayView extends StatefulWidget {
  const AuthGatewayView({super.key});

  @override
  State<AuthGatewayView> createState() => _AuthGatewayViewState();
}

class _AuthGatewayViewState extends State<AuthGatewayView> with TickerProviderStateMixin {
  late AnimationController _gridAnimController;
  late AnimationController _pulseController;

  AuthIdentifierType _selectedPrimaryMode = AuthIdentifierType.username;
  bool _isObscured = true;
  bool _isAuthenticating = false;

  final TextEditingController _identifierController = TextEditingController();
  final TextEditingController _credentialController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _gridAnimController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat(reverse: true);

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _gridAnimController.dispose();
    _pulseController.dispose();
    _identifierController.dispose();
    _credentialController.dispose();
    super.dispose();
  }

  void _handleAuthentication(String providerName) async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isAuthenticating = true);

    // Simulating secure token handshake with backend gateway
    await Future.delayed(const Duration(milliseconds: 1800));

    if (!mounted) return;
    setState(() => _isAuthenticating = false);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Successfully authenticated via $providerName protocol.'),
        backgroundColor: const Color(0xFF0284C7),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. Professional "X" Background Architecture & Geometric Grid
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF030712),
                    Color(0xFF0F172A),
                    Color(0xFF1E1B4B),
                  ],
                ),
              ),
            ),
          ),

          // Custom X-Lattice Overlay Grid & Nodes
          Positioned.fill(
            child: AnimatedBuilder(
              animation: _gridAnimController,
              builder: (context, child) {
                return CustomPaint(
                  painter: XGridMatrixPainter(progress: _gridAnimController.value),
                );
              },
            ),
          ),

          // Ambient Background Glow Nodes
          AnimatedBuilder(
            animation: _pulseController,
            builder: (context, child) {
              return Stack(
                children: [
                  Positioned(
                    top: 80 + (_pulseController.value * 40),
                    left: 50,
                    child: _buildAmbientNode(280, const Color(0xFF0284C7)),
                  ),
                  Positioned(
                    bottom: 100 - (_pulseController.value * 30),
                    right: 40,
                    child: _buildAmbientNode(320, const Color(0xFF7C3AED)),
                  ),
                ],
              );
            },
          ),

          // 2. Primary Glassmorphic Authentication Card Container
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 460),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(28),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
                    child: Container(
                      padding: const EdgeInsets.all(36),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.04),
                        borderRadius: BorderRadius.circular(28),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.12),
                          width: 1.2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.4),
                            blurRadius: 40,
                            spreadRadius: -5,
                          ),
                        ],
                      ),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            // Enterprise Header Avatar / Logo node
                            Center(
                              child: Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: const Color(0xFF38BDF8).withValues(alpha: 0.1),
                                  border: Border.all(
                                    color: const Color(0xFF38BDF8).withValues(alpha: 0.3),
                                  ),
                                ),
                                child: const Icon(
                                  Icons.fingerprint_rounded,
                                  size: 40,
                                  color: Color(0xFF38BDF8),
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            const Text(
                              'NEBULA IDENTITY',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 3.5,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Secure Multi-Factor Authentication Terminal',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 12,
                                letterSpacing: 0.5,
                                color: Colors.white.withValues(alpha: 0.6),
                              ),
                            ),
                            const SizedBox(height: 28),

                            // Identity Input Mode Selector Toggle
                            Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.25),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.08),
                                ),
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: _buildModeTab(
                                      title: 'Username',
                                      isSelected: _selectedPrimaryMode == AuthIdentifierType.username,
                                      onTap: () => setState(() {
                                        _selectedPrimaryMode = AuthIdentifierType.username;
                                        _identifierController.clear();
                                      }),
                                    ),
                                  ),
                                  Expanded(
                                    child: _buildModeTab(
                                      title: 'Phone Number',
                                      isSelected: _selectedPrimaryMode == AuthIdentifierType.phone,
                                      onTap: () => setState(() {
                                        _selectedPrimaryMode = AuthIdentifierType.phone;
                                        _identifierController.clear();
                                      }),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 24),

                            // Dynamic Primary Text Fields
                            _buildEnterpriseTextField(
                              controller: _identifierController,
                              hintText: _selectedPrimaryMode == AuthIdentifierType.username
                                  ? 'Enter Username / System Handle'
                                  : 'Enter Phone Number (+234...)',
                              prefixIcon: _selectedPrimaryMode == AuthIdentifierType.username
                                  ? Icons.alternate_email_rounded
                                  : Icons.phone_android_rounded,
                              keyboardType: _selectedPrimaryMode == AuthIdentifierType.phone
                                  ? TextInputType.phone
                                  : TextInputType.text,
                            ),
                            const SizedBox(height: 16),
                            _buildEnterpriseTextField(
                              controller: _credentialController,
                              hintText: 'Enter Passcode / Security Token',
                              prefixIcon: Icons.lock_outline_rounded,
                              obscureText: _isObscured,
                              suffixIcon: IconButton(
                                icon: Icon(
                                  _isObscured ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                                  color: Colors.white60,
                                  size: 20,
                                ),
                                onPressed: () => setState(() => _isObscured = !_isObscured),
                              ),
                            ),
                            const SizedBox(height: 24),

                            // Main Authentication Action Button
                            SizedBox(
                              height: 52,
                              child: ElevatedButton(
                                onPressed: _isAuthenticating
                                    ? null
                                    : () => _handleAuthentication('Standard Credential'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF38BDF8),
                                  foregroundColor: const Color(0xFF0F172A),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  elevation: 6,
                                  shadowColor: const Color(0xFF38BDF8).withValues(alpha: 0.4),
                                ),
                                child: _isAuthenticating
                                    ? const SizedBox(
                                  height: 22,
                                  width: 22,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2.5,
                                    color: Color(0xFF0F172A),
                                  ),
                                )
                                    : const Text(
                                  'SECURE AUTHENTICATE',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 1.5,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 24),

                            // Divider Rule
                            Row(
                              children: [
                                Expanded(
                                  child: Divider(
                                    color: Colors.white.withValues(alpha: 0.15),
                                    thickness: 1,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 12),
                                  child: Text(
                                    'OR FEDERATED ACCESS',
                                    style: TextStyle(
                                      fontSize: 10,
                                      letterSpacing: 1.2,
                                      color: Colors.white.withValues(alpha: 0.4),
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Divider(
                                    color: Colors.white.withValues(alpha: 0.15),
                                    thickness: 1,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 24),

                            // Social & Federated SSO Identity Providers
                            Row(
                              children: [
                                Expanded(
                                  child: _buildFederatedIdentityButton(
                                    label: 'Google',
                                    iconPathAsset: 'G',
                                    accentColor: const Color(0xFFEA4335),
                                    onPressed: () => _handleAuthentication('Google SSO'),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: _buildFederatedIdentityButton(
                                    label: 'Apple',
                                    iconData: Icons.apple,
                                    accentColor: Colors.white,
                                    onPressed: () => _handleAuthentication('Apple ID'),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: _buildFederatedIdentityButton(
                                    label: 'Facebook',
                                    iconData: Icons.facebook_rounded,
                                    accentColor: const Color(0xFF1877F2),
                                    onPressed: () => _handleAuthentication('Meta SSO'),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModeTab({
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF38BDF8).withValues(alpha: 0.15) : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected ? const Color(0xFF38BDF8).withValues(alpha: 0.4) : Colors.transparent,
          ),
        ),
        child: Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            color: isSelected ? const Color(0xFF38BDF8) : Colors.white60,
          ),
        ),
      ),
    );
  }

  Widget _buildEnterpriseTextField({
    required TextEditingController controller,
    required String hintText,
    required IconData prefixIcon,
    bool obscureText = false,
    Widget? suffixIcon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      style: const TextStyle(color: Colors.white, fontSize: 14),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Field cannot be blank';
        }
        return null;
      },
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.35), fontSize: 13),
        prefixIcon: Icon(prefixIcon, color: const Color(0xFF38BDF8), size: 20),
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: Colors.black.withValues(alpha: 0.3),
        contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.08)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFF38BDF8), width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFEF4444), width: 1.2),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFEF4444), width: 1.5),
        ),
      ),
    );
  }

  Widget _buildFederatedIdentityButton({
    required String label,
    IconData? iconData,
    String? iconPathAsset,
    required Color accentColor,
    required VoidCallback onPressed,
  }) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 12),
        backgroundColor: Colors.white.withValues(alpha: 0.02),
        side: BorderSide(color: Colors.white.withValues(alpha: 0.12)),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (iconData != null)
            Icon(iconData, color: accentColor, size: 18)
          else
            Text(
              iconPathAsset ?? '',
              style: TextStyle(
                color: accentColor,
                fontWeight: FontWeight.w900,
                fontSize: 16,
              ),
            ),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAmbientNode(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color.withValues(alpha: 0.15),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.3),
            blurRadius: 120,
            spreadRadius: 40,
          ),
        ],
      ),
    );
  }
}

/// Custom Background Painter rendering an algorithmic "X-Lattice" Matrix Grid Pattern
class XGridMatrixPainter extends CustomPainter {
  final double progress;

  XGridMatrixPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final Paint linePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.035)
      ..strokeWidth = 1.0;

    final Paint accentLinePaint = Paint()
      ..color = const Color(0xFF38BDF8).withValues(alpha: 0.08)
      ..strokeWidth = 1.5;

    const double step = 45.0;

    // Draw vertical and horizontal structural matrix lines
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), linePaint);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), linePaint);
    }

    // Draw dynamic "X" intersection nodes across the grid structure
    for (double x = step * 2; x < size.width; x += step * 3) {
      for (double y = step * 2; y < size.height; y += step * 3) {
        final double offsetVal = (progress * 15);
        final Offset center = Offset(x + offsetVal, y - offsetVal);

        canvas.drawLine(
          Offset(center.dx - 6, center.dy - 6),
          Offset(center.dx + 6, center.dy + 6),
          accentLinePaint,
        );
        canvas.drawLine(
          Offset(center.dx - 6, center.dy + 6),
          Offset(center.dx + 6, center.dy - 6),
          accentLinePaint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant XGridMatrixPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}