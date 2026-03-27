import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.creamWhite,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              physics: const NeverScrollableScrollPhysics(),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                  maxHeight: constraints.maxHeight,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const Spacer(flex: 2),
                      // Business Logo
                      Image.asset(
                        'assets/images/business_logo.png',
                        width: 48,
                        height: 48,
                        errorBuilder: (context, error, stackTrace) => Container(
                          width: 48,
                          height: 48,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.primary,
                          ),
                          child: const Icon(
                            Icons.coffee_maker,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Business Name
                      Text(
                        "L'ATELIER DU CAFE",
                        style: GoogleFonts.notoSerif(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryContainer,
                          letterSpacing: 2.5,
                        ),
                      ),
                      const Spacer(flex: 2),
                      // Welcome heading
                      Text(
                        'Join us today',
                        style: GoogleFonts.cormorantGaramond(
                          fontSize: 26,
                          fontWeight: FontWeight.w700,
                          fontStyle: FontStyle.italic,
                          color: AppColors.darkText,
                        ),
                      ),
                      const Spacer(flex: 2),
                      // Full Name field
                      _buildLabel('FULL NAME'),
                      const SizedBox(height: 6),
                      _buildTextField(hintText: 'John Doe'),
                      const SizedBox(height: 12),
                      // Email field
                      _buildLabel('EMAIL'),
                      const SizedBox(height: 6),
                      _buildTextField(hintText: 'name@example.com'),
                      const SizedBox(height: 12),
                      // Phone field
                      _buildLabel('PHONE NUMBER'),
                      const SizedBox(height: 6),
                      _buildTextField(hintText: '+1 234 567 8900'),
                      const SizedBox(height: 12),
                      // Password field
                      _buildLabel('PASSWORD'),
                      const SizedBox(height: 6),
                      _buildTextField(hintText: '••••••••', obscureText: true),
                      const SizedBox(height: 12),
                      // Confirm Password field
                      _buildLabel('CONFIRM PASSWORD'),
                      const SizedBox(height: 6),
                      _buildTextField(hintText: '••••••••', obscureText: true),
                      const Spacer(flex: 3),
                      // Create Account button
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton(
                          onPressed: () {
                            // After signup, take user to the app
                            Navigator.pushReplacementNamed(context, '/home');
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.accent,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(999),
                            ),
                            elevation: 8,
                            shadowColor: AppColors.accent.withValues(alpha: 0.2),
                          ),
                          child: Text(
                            'Create Account',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                      const Spacer(flex: 3),
                      // Sign In Link
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Already have account? ',
                            style: GoogleFonts.nunitoSans(
                              fontSize: 14,
                              color: AppColors.warmBrown,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.pop(context);
                            },
                            child: Text(
                              'Sign In',
                              style: GoogleFonts.nunitoSans(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: AppColors.accent,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const Spacer(flex: 2),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(left: 4),
        child: Text(
          text,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 10,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.8,
            color: AppColors.lightBrown,
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({required String hintText, bool obscureText = false}) {
    return SizedBox(
      height: 48,
      child: TextField(
        obscureText: obscureText,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: GoogleFonts.nunitoSans(
            fontSize: 14,
            color: AppColors.outlineVariant,
          ),
          filled: true,
          fillColor: Colors.white,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: AppColors.borderLight),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: AppColors.borderLight),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: AppColors.secondary, width: 2),
          ),
        ),
      ),
    );
  }
}
