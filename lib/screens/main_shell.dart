import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../theme/app_colors.dart';
import '../utils/global_keys.dart';
import 'dart:ui';
import 'home_screen.dart';
import 'menu_screen.dart';
import 'cart_screen.dart';
import 'store_finder_screen.dart';
import 'profile_screen.dart';
import 'package:animations/animations.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => MainShellState();
}

class MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    MenuScreen(),
    CartScreen(),
    StoreFinderScreen(),
    ProfileScreen(),
  ];

  void switchTab(int index) {
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageTransitionSwitcher(
        duration: const Duration(milliseconds: 400),
        transitionBuilder: (child, primaryAnimation, secondaryAnimation) {
          return FadeThroughTransition(
            animation: primaryAnimation,
            secondaryAnimation: secondaryAnimation,
            child: child,
          );
        },
        child: KeyedSubtree(
          key: ValueKey<int>(_currentIndex),
          child: _screens[_currentIndex],
        ),
      ),
      extendBody: true,
      bottomNavigationBar: SafeArea(
        child: Container(
          margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          height: 76,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // Glassmorphism background (Clipped)
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(999),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.08),
                        blurRadius: 32,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                      child: Container(
                        color: AppColors.surface.withValues(alpha: 0.8),
                      ),
                    ),
                  ),
                ),
              ),
              // Navigation Items (Unclipped to allow active spill-over)
              Positioned.fill(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _BottomNavItem(
                      icon: Icons.home,
                      label: 'HOME',
                      isActive: _currentIndex == 0,
                      onTap: () => switchTab(0),
                    ),
                    _BottomNavItem(
                      icon: Icons.restaurant_menu,
                      label: 'MENU',
                      isActive: _currentIndex == 1,
                      onTap: () => switchTab(1),
                    ),
                    Consumer<CartProvider>(
                      builder: (context, cart, child) {
                        return _BottomNavItem(
                          key: GlobalKeys.orderTabKey,
                          icon: Icons.local_cafe,
                          label: 'ORDER',
                          isActive: _currentIndex == 2,
                          onTap: () => switchTab(2),
                          badgeCount: cart.itemCount,
                        );
                      },
                    ),
                    _BottomNavItem(
                      icon: Icons.location_on,
                      label: 'FIND',
                      isActive: _currentIndex == 3,
                      onTap: () => switchTab(3),
                    ),
                    _BottomNavItem(
                      icon: Icons.person,
                      label: 'PROFILE',
                      isActive: _currentIndex == 4,
                      onTap: () => switchTab(4),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BottomNavItem extends StatefulWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;
  final int badgeCount;

  const _BottomNavItem({
    super.key,
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
    this.badgeCount = 0,
  });

  @override
  State<_BottomNavItem> createState() => _BottomNavItemState();
}

class _BottomNavItemState extends State<_BottomNavItem> with SingleTickerProviderStateMixin {
  late AnimationController _popController;
  late Animation<double> _popAnimation;

  @override
  void initState() {
    super.initState();
    _popController = AnimationController(vsync: this, duration: const Duration(milliseconds: 400));
    _popAnimation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.3).chain(CurveTween(curve: Curves.easeOut)), weight: 40),
      TweenSequenceItem(tween: Tween(begin: 1.3, end: 1.0).chain(CurveTween(curve: Curves.elasticOut)), weight: 60),
    ]).animate(_popController);
  }

  @override
  void didUpdateWidget(covariant _BottomNavItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.badgeCount > oldWidget.badgeCount) {
      _popController.forward(from: 0.0);
    }
  }

  @override
  void dispose() {
    _popController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 60,
        height: 60,
        child: AnimatedScale(
          scale: widget.isActive ? 1.15 : 1.0,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutBack,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOutBack,
            transform: Matrix4.translationValues(0, widget.isActive ? -10.0 : 0.0, 0),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: widget.isActive ? AppColors.primaryContainer : Colors.transparent,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ScaleTransition(
                  scale: _popAnimation,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Icon(
                        widget.icon,
                        size: widget.isActive ? 26 : 24,
                        color: widget.isActive ? Colors.white : AppColors.lightBrown,
                      ),
                      if (widget.badgeCount > 0)
                        Positioned(
                          top: -4,
                          right: -4,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                              color: Colors.redAccent,
                              shape: BoxShape.circle,
                            ),
                            child: AnimatedSwitcher(
                              duration: const Duration(milliseconds: 300),
                              transitionBuilder: (child, animation) {
                                return ScaleTransition(scale: animation, child: child);
                              },
                              child: Text(
                                '${widget.badgeCount}',
                                key: ValueKey<int>(widget.badgeCount),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 8,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  widget.label,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: widget.isActive ? 8 : 9,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.8,
                    color: widget.isActive ? Colors.white : AppColors.lightBrown,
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
