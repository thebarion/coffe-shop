import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF3B1F0E),
              Color(0xFF2A1508),
              Color(0xFF1A0D04),
            ],
          ),
        ),
        child: Stack(
          children: [
            // Atmospheric glow
            Positioned(
              top: MediaQuery.of(context).size.height * 0.3,
              left: -50,
              right: -50,
              child: Container(
                height: 300,
                decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                  borderRadius: BorderRadius.circular(200),
                  gradient: RadialGradient(
                    colors: [
                      AppColors.secondary.withValues(alpha: 0.15),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
            // Bottom coffee image overlay
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              height: MediaQuery.of(context).size.height * 0.4,
              child: ShaderMask(
                shaderCallback: (bounds) => LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    Colors.white.withValues(alpha: 0.2),
                    Colors.transparent,
                  ],
                ).createShader(bounds),
                blendMode: BlendMode.dstIn,
                child: Image.network(
                  'https://lh3.googleusercontent.com/aida-public/AB6AXuDnYzYg6Q2TQ4nk3Z46d982ysvPZc31SySND0zuKszjFJUQqUwzQDocM3GGH-aLU2sqmg0TtMIWnNWIvMIIqCPLM8mpMP_1O2pwF5NasgLKvOllbffVP3LQbUtaukXlDPKK-I2TAnVxgKQxtw0xNK51QSnB5EgEegRH5lxCxvF1luc_IDNuOZ2lUjnDfYE66OUdunRYd0AKj8ufcm9dt1yDNNQFQU2sN787_BwcRKXhr_DqesgTOaVcFALjZdb3tMEWPLIzkNZNaLDY',
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const SizedBox(),
                ),
              ),
            ),
            // Center content
            Align(
              alignment: const Alignment(0, -0.3),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Logo circle
                  Container(
                    width: 130,
                    height: 130,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.secondaryContainer,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.3),
                          blurRadius: 40,
                          offset: const Offset(0, 12),
                        ),
                      ],
                    ),
                    child: ClipOval(
                      child: Image.asset(
                        'assets/images/business_logo.png',
                        fit: BoxFit.contain,
                        errorBuilder: (_, __, ___) => const Icon(
                          Icons.coffee,
                          color: AppColors.primaryContainer,
                          size: 60,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  // Wordmark
                  Text(
                    'COFFEE\nCULTURE',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.notoSerif(
                      fontSize: 36,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      height: 1.15,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Tagline
                  Text(
                    'Your local café',
                    style: GoogleFonts.cormorantGaramond(
                      fontSize: 18,
                      fontStyle: FontStyle.italic,
                      color: AppColors.creamWhite.withValues(alpha: 0.9),
                    ),
                  ),
                ],
              ),
            ),
            // Bottom CTA
            Positioned(
              bottom: 60,
              left: 32,
              right: 32,
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pushReplacementNamed(context, '/sign-in');
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.accent,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(999),
                        ),
                        elevation: 8,
                        textStyle: GoogleFonts.plusJakartaSans(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.5,
                        ),
                      ),
                      child: const Text('GET STARTED'),
                    ),
                  ),
                  // Pagination dots removed as per request
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
