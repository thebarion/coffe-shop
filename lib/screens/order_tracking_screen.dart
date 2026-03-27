import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
import '../data/mock_data.dart';

class OrderTrackingScreen extends StatelessWidget {
  const OrderTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.creamWhite,
      appBar: AppBar(
        backgroundColor: AppColors.surface.withValues(alpha: 0.9),
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              border: Border.all(color: AppColors.borderLight),
            ),
            child: const Icon(Icons.arrow_back, size: 20, color: AppColors.primary),
          ),
        ),
        title: Text(
          'Order Status',
          style: GoogleFonts.cormorantGaramond(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: AppColors.darkText,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 100),
        child: Column(
          children: [
            // Store Info Banner
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.primaryContainer,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.15),
                    blurRadius: 24,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.surface.withValues(alpha: 0.1),
                    ),
                    child: const Icon(Icons.coffee, color: AppColors.creamWhite),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Coffee Culture Café & Eatery',
                          style: GoogleFonts.cormorantGaramond(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            fontStyle: FontStyle.italic,
                            color: AppColors.creamWhite,
                          ),
                        ),
                        Text(
                          'Ready in ~10 mins',
                          style: GoogleFonts.nunitoSans(
                            fontSize: 13,
                            fontWeight: FontWeight.w300,
                            color: AppColors.creamWhite.withValues(alpha: 0.8),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            // Step Progress Tracker
            _StepTracker(),
            const SizedBox(height: 32),
            // Order Summary Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.borderLight),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.02),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'ORDER DETAILS #8291',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1,
                          color: AppColors.outline,
                        ),
                      ),
                      Text(
                        '2 Items',
                        style: GoogleFonts.nunitoSans(
                          fontSize: 10,
                          color: AppColors.outline,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Item 1
                  _OrderItem(
                    name: mockProducts[0].name,
                    details: 'Oat Milk, Extra Hot',
                    cals: mockProducts[0].kcal,
                    imageUrl: mockProducts[0].imageUrl,
                    localImage: mockProducts[0].localImage,
                  ),
                  const SizedBox(height: 16),
                  // Item 2
                  _OrderItem(
                    name: mockProducts[2].name,
                    details: 'Warmed, Raspberry Jam',
                    cals: mockProducts[2].kcal,
                    imageUrl: mockProducts[2].imageUrl,
                    localImage: mockProducts[2].localImage,
                  ),
                  const SizedBox(height: 20),
                  Divider(color: AppColors.surfaceContainerLow),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total Amount',
                        style: GoogleFonts.nunitoSans(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                      Text(
                        '\$14.50',
                        style: GoogleFonts.nunitoSans(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Get Directions button
            SizedBox(
              width: double.infinity,
              height: 52,
              child: OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.near_me, size: 20, color: AppColors.accent),
                label: Text(
                  'Get Directions',
                  style: GoogleFonts.nunitoSans(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.accent,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28),
                  ),
                  side: const BorderSide(color: AppColors.borderLight, width: 2),
                  backgroundColor: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StepTracker extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        children: [
          _Step(
            status: StepStatus.completed,
            title: 'Order Confirmed',
            subtitle: "We've received your request",
            isLast: false,
          ),
          _Step(
            status: StepStatus.active,
            title: 'Being Prepared',
            subtitle: 'Our barista is crafting your order',
            isLast: false,
          ),
          _Step(
            status: StepStatus.upcoming,
            title: 'Almost Ready',
            subtitle: 'Quality check in progress',
            isLast: false,
          ),
          _Step(
            status: StepStatus.upcoming,
            title: 'Ready for Pickup',
            subtitle: 'Look for your name at the counter',
            isLast: true,
          ),
        ],
      ),
    );
  }
}

enum StepStatus { completed, active, upcoming }

class _Step extends StatelessWidget {
  final StepStatus status;
  final String title;
  final String subtitle;
  final bool isLast;

  const _Step({
    required this.status,
    required this.title,
    required this.subtitle,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: status == StepStatus.completed
                    ? AppColors.accent
                    : status == StepStatus.active
                        ? Colors.white
                        : AppColors.warmBeige,
                border: status == StepStatus.active
                    ? Border.all(color: AppColors.secondary, width: 2)
                    : status == StepStatus.upcoming
                        ? Border.all(color: AppColors.borderLight)
                        : null,
              ),
              child: status == StepStatus.completed
                  ? const Icon(Icons.check, size: 18, color: Colors.white)
                  : status == StepStatus.active
                      ? Center(
                          child: Container(
                            width: 12,
                            height: 12,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.secondary,
                            ),
                          ),
                        )
                      : null,
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 48,
                color: AppColors.borderLight,
              ),
          ],
        ),
        const SizedBox(width: 24),
        Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.nunitoSans(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: GoogleFonts.nunitoSans(
                  fontSize: 11,
                  color: AppColors.warmBrown,
                ),
              ),
              if (!isLast) const SizedBox(height: 20),
            ],
          ),
        ),
      ],
    );
  }
}

class _OrderItem extends StatelessWidget {
  final String name;
  final String details;
  final String cals;
  final String imageUrl;
  final String? localImage;

  const _OrderItem({
    required this.name,
    required this.details,
    required this.cals,
    required this.imageUrl,
    this.localImage,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: localImage != null
              ? Image.asset(
                  localImage!,
                  width: 56,
                  height: 56,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    width: 56,
                    height: 56,
                    color: AppColors.warmBeige,
                  ),
                )
              : Image.network(
                  imageUrl,
                  width: 56,
                  height: 56,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    width: 56,
                    height: 56,
                    color: AppColors.warmBeige,
                  ),
                ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    name,
                    style: GoogleFonts.nunitoSans(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
                    ),
                  ),
                  Text(
                    cals,
                    style: GoogleFonts.nunitoSans(
                      fontSize: 11,
                      color: AppColors.warmBrown,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                details,
                style: GoogleFonts.nunitoSans(
                  fontSize: 11,
                  color: AppColors.warmBrown,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
