import 'package:flutter/material.dart';
import 'package:rickandmorty/consrants.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _portalController;
  late AnimationController _fadeController;
  late Animation<double> _portalScale;
  late Animation<double> _portalOpacity;
  late Animation<double> _logoFade;

  @override
  void initState() {
    super.initState();

    _portalController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _portalScale = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _portalController, curve: Curves.elasticOut),
    );

    _portalOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _portalController, curve: Curves.easeIn),
    );

    _logoFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeIn),
    );

    _portalController.forward().then((_) {
      _fadeController.forward();
    });

    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacementNamed(context, '/');
      }
    });
  }

  @override
  void dispose() {
    _portalController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Constants.darkTheme.scaffoldBackgroundColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Portal + صورة Rick & Morty
            AnimatedBuilder(
              animation: _portalController,
              builder: (context, child) {
                return Opacity(
                  opacity: _portalOpacity.value,
                  child: Transform.scale(
                    scale: _portalScale.value,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // الحلقات
                        _buildPortalRing(220, Constants.portalGreen.withValues(alpha: 0.15)),
                        _buildPortalRing(180, Constants.portalGreen.withValues(alpha: 0.3)),
                        _buildPortalRing(140, Constants.portalGreen.withValues(alpha: 0.5)),

                        // النواة
                        Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Constants.portalGreen.withValues(alpha: 0.2),
                            boxShadow: [
                              BoxShadow(
                                color: Constants.portalGreen.withValues(alpha: 0.6),
                                blurRadius: 40,
                                spreadRadius: 10,
                              ),
                            ],
                          ),
                        ),

                        // صورة Rick & Morty جوه الـ Portal
                        ClipOval(
                          child: Image.asset(
                            'assets/images/rick_and_morty.jpeg',
                            width: 115,
                            height: 115,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 30),

            // لوجو Rick and Morty
            FadeTransition(
              opacity: _logoFade,
              child: Image.asset(
                'assets/images/rick_and_morty_logo.jpeg',
                width: 200,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPortalRing(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: color, width: 3),
      ),
    );
  }
}