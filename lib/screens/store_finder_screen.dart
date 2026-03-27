import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme/app_colors.dart';
import '../widgets/unified_app_bar.dart';
import '../data/locations_data.dart';

class StoreFinderScreen extends StatefulWidget {
  const StoreFinderScreen({super.key});

  @override
  State<StoreFinderScreen> createState() => _StoreFinderScreenState();
}

class _StoreFinderScreenState extends State<StoreFinderScreen> {
  final MapController _mapController = MapController();
  final PageController _pageController = PageController(viewportFraction: 0.85);
  
  Set<String> _favoriteIds = {};
  bool _showingFavorites = false;
  int _selectedIndex = 0;
  bool _mapError = false;

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final favList = prefs.getStringList('favorite_locations') ?? [];
    setState(() {
      _favoriteIds = favList.toSet();
    });
  }

  Future<void> _toggleFavorite(String id) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      if (_favoriteIds.contains(id)) {
        _favoriteIds.remove(id);
      } else {
        _favoriteIds.add(id);
      }
    });
    await prefs.setStringList('favorite_locations', _favoriteIds.toList());
  }

  List<LocationModel> get _displayedLocations {
    if (_showingFavorites) {
      return locations.where((loc) => _favoriteIds.contains(loc.id)).toList();
    }
    return locations;
  }

  void _onMarkerTapped(int index, LocationModel loc) {
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _mapController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final displayedList = _displayedLocations;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const UnifiedAppBar(title: 'Find a Café'),
      body: Column(
        children: [
          // Header Controls
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Row(
              children: [
                Expanded(
                  child: _HeaderToggle(
                    title: 'Nearby',
                    isSelected: !_showingFavorites,
                    onTap: () {
                      setState(() {
                        _showingFavorites = false;
                        _selectedIndex = 0;
                        if (displayedList.isNotEmpty) {
                          _pageController.jumpToPage(0);
                        }
                      });
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _HeaderToggle(
                    title: 'Favorite Locations',
                    isSelected: _showingFavorites,
                    onTap: () {
                      setState(() {
                        _showingFavorites = true;
                        _selectedIndex = 0;
                        if (_displayedLocations.isNotEmpty) {
                          _pageController.jumpToPage(0);
                        }
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
          
          Expanded(
            child: Stack(
              children: [
                // Map
                _mapError
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.signal_wifi_off, size: 48, color: AppColors.outlineVariant),
                            const SizedBox(height: 16),
                            Text(
                              'Failed to load map tiles.',
                              style: GoogleFonts.plusJakartaSans(color: AppColors.secondary),
                            ),
                          ],
                        ),
                      )
                    : FlutterMap(
                        mapController: _mapController,
                        options: MapOptions(
                          initialCenter: displayedList.isNotEmpty 
                              ? LatLng(displayedList[_selectedIndex].lat, displayedList[_selectedIndex].lng)
                              : const LatLng(43.651070, -79.347015), // Default Toronto
                          initialZoom: 12.0,
                        ),
                        children: [
                          TileLayer(
                            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                            userAgentPackageName: 'com.example.coffee_culture_app',
                            errorTileCallback: (tile, error, stackTrace) {
                              if (!_mapError) {
                                WidgetsBinding.instance.addPostFrameCallback((_) {
                                  setState(() => _mapError = true);
                                });
                              }
                            },
                          ),
                          MarkerLayer(
                            markers: displayedList.asMap().entries.map((entry) {
                              final int idx = entry.key;
                              final LocationModel loc = entry.value;
                              final bool isSelected = idx == _selectedIndex;

                              return Marker(
                                point: LatLng(loc.lat, loc.lng),
                                width: isSelected ? 48.0 : 36.0,
                                height: isSelected ? 48.0 : 36.0,
                                alignment: Alignment.topCenter,
                                child: GestureDetector(
                                  onTap: () => _onMarkerTapped(idx, loc),
                                  child: Icon(
                                    Icons.location_on,
                                    size: isSelected ? 48 : 36,
                                    color: isSelected ? AppColors.accent : AppColors.primary,
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                      
                // Bottom Carousel
                if (displayedList.isEmpty)
                  Positioned(
                    bottom: 120,
                    left: 24,
                    right: 24,
                    child: Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainerLowest,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.1),
                            blurRadius: 16,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Text(
                        _showingFavorites 
                            ? 'No favorite locations saved yet.' 
                            : 'No locations available.',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.plusJakartaSans(
                          color: AppColors.secondary,
                        ),
                      ),
                    ),
                  )
                else
                  Positioned(
                    bottom: 100, // accommodate safe area and bottom nav
                    left: 0,
                    right: 0,
                    height: 200,
                    child: PageView.builder(
                      controller: _pageController,
                      physics: const BouncingScrollPhysics(),
                      onPageChanged: (index) {
                        setState(() {
                          _selectedIndex = index;
                        });
                        final loc = displayedList[index];
                        _mapController.move(LatLng(loc.lat, loc.lng), 14.0);
                      },
                      itemCount: displayedList.length,
                      itemBuilder: (context, index) {
                        final loc = displayedList[index];
                        final isFavorite = _favoriteIds.contains(loc.id);
                        return _LocationCard(
                          location: loc,
                          isFavorite: isFavorite,
                          onFavoriteToggle: () => _toggleFavorite(loc.id),
                        );
                      },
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

class _HeaderToggle extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const _HeaderToggle({
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.accent : AppColors.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.accent : AppColors.outlineVariant.withValues(alpha: 0.3),
          ),
          boxShadow: [
            if (isSelected)
              BoxShadow(
                color: AppColors.accent.withValues(alpha: 0.3),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
          ],
        ),
        alignment: Alignment.center,
        child: Text(
          title,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: isSelected ? Colors.white : AppColors.secondary,
          ),
        ),
      ),
    );
  }
}

class _LocationCard extends StatelessWidget {
  final LocationModel location;
  final bool isFavorite;
  final VoidCallback onFavoriteToggle;

  const _LocationCard({
    required this.location,
    required this.isFavorite,
    required this.onFavoriteToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: AppColors.outlineVariant.withValues(alpha: 0.2),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      location.city,
                      style: GoogleFonts.notoSerif(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${location.address}, ${location.province}',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 13,
                        color: AppColors.secondary,
                      ),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: onFavoriteToggle,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: isFavorite ? AppColors.accent.withValues(alpha: 0.1) : AppColors.surfaceContainerLow,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    isFavorite ? Icons.favorite : Icons.favorite_border,
                    size: 20,
                    color: isFavorite ? AppColors.accent : AppColors.outlineVariant,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.schedule, size: 16, color: AppColors.secondary),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  location.hours,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 12,
                    color: AppColors.secondary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(Icons.call, size: 16, color: AppColors.secondary),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  location.phone,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 12,
                    color: AppColors.secondary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerRight,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Get Directions',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.accent,
                  ),
                ),
                const SizedBox(width: 4),
                const Icon(Icons.directions, size: 18, color: AppColors.accent),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
