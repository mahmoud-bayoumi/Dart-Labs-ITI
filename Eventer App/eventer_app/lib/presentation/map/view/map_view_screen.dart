import 'dart:ui' as ui;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_dimens.dart';
import 'package:eventer_app/core/constants/app_text_styles.dart';
import 'package:eventer_app/data/datasources/dummy_data_source.dart';
import 'package:eventer_app/app/routes.dart';

/// Map View screen — pixel-matched to Figma.
///
/// Layout:
/// - Full-screen OpenStreetMap (no API key required)
/// - Floating search bar at top (back arrow + "Find for food or restaurant…" + location target)
/// - Horizontal category filter chips below search bar
/// - Colored event-marker pins on the map (rounded square + triangle pointer)
/// - Filter button (primary blue circle) bottom-right
/// - Peek card at bottom showing the closest/selected event
class MapViewScreen extends StatefulWidget {
  const MapViewScreen({super.key});

  @override
  State<MapViewScreen> createState() => _MapViewScreenState();
}

/// Mock map center — Northeast Bellevue, WA (matches Figma street labels).
const _mapCenter = LatLng(47.620, -122.182);

/// Mock event pin data matching the Figma markers.
const _markerData = [
  _MarkerInfo(
    latLng: LatLng(47.626, -122.191),
    color: Color(0xFF5669FF), // Music (blue)
    icon: Icons.music_note_rounded,
    eventIndex: 0,
  ),
  _MarkerInfo(
    latLng: LatLng(47.622, -122.175),
    color: Color(0xFF1DC56B), // Food (green)
    icon: Icons.restaurant_menu_rounded,
    eventIndex: 2,
  ),
  _MarkerInfo(
    latLng: LatLng(47.617, -122.180),
    color: Color(0xFFFF4C60), // Sports (red)
    icon: Icons.sports_basketball_outlined,
    eventIndex: 3,
  ),
  _MarkerInfo(
    latLng: LatLng(47.619, -122.169),
    color: Color(0xFF29B6F6), // Art (teal)
    icon: Icons.palette_outlined,
    eventIndex: 1,
  ),
];

class _MapViewScreenState extends State<MapViewScreen> {
  final _mapController = MapController();
  String _selectedCategory = 'Sports';
  int _selectedMarkerIndex = 2; // Default shown event card (Mother's Day)

  final _categories = const [
    _CategoryItem(label: 'Sports', icon: Icons.sports_basketball_outlined, color: Color(0xFFFF4C60)),
    _CategoryItem(label: 'Music', icon: Icons.music_note_rounded, color: Color(0xFF5669FF)),
    _CategoryItem(label: 'Food', icon: Icons.restaurant_menu_rounded, color: Color(0xFF1DC56B)),
    _CategoryItem(label: 'Art', icon: Icons.palette_outlined, color: Color(0xFF9747FF)),
    _CategoryItem(label: 'Tech', icon: Icons.computer_outlined, color: Color(0xFF29B6F6)),
  ];

  @override
  Widget build(BuildContext context) {
    final events = DummyDataSource.events;
    final selectedEvent = events[_markerData[_selectedMarkerIndex].eventIndex];

    return Scaffold(
      backgroundColor: AppColors.backgroundGrey,
      body: Stack(
        children: [
          // ── Full-screen interactive map ─────────────────────────────────
          Positioned.fill(
            child: FlutterMap(
              mapController: _mapController,
              options: MapOptions(
                initialCenter: _mapCenter,
                initialZoom: 14.5,
                minZoom: 10,
                maxZoom: 18,
                interactionOptions: const InteractionOptions(
                  flags: InteractiveFlag.all,
                ),
              ),
              children: [
                // OpenStreetMap tile layer (no API key needed)
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.eventhub.eventer_app',
                  // Light grey map style matching Figma
                  tileBuilder: _greyMapTileBuilder,
                  fallbackUrl: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                ),
                // Event marker pins
                MarkerLayer(
                  markers: List.generate(_markerData.length, (i) {
                    final m = _markerData[i];
                    return Marker(
                      point: m.latLng,
                      width: 52,
                      height: 64,
                      child: GestureDetector(
                        onTap: () => setState(() => _selectedMarkerIndex = i),
                        child: _EventPin(
                          color: m.color,
                          icon: m.icon,
                          isSelected: _selectedMarkerIndex == i,
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),

          // ── Top overlay: search bar + categories ────────────────────────
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Search bar row
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 52,
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(AppDimens.radiusPill),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x1A000000),
                                  blurRadius: 12,
                                  offset: Offset(0, 4),
                                ),
                              ],
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Row(
                              children: [
                                GestureDetector(
                                  onTap: () => Navigator.pop(context),
                                  child: const Icon(
                                    Icons.arrow_back_ios_new_rounded,
                                    size: 18,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    'Find for food or restaurant...',
                                    style: AppTextStyles.inputHint,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        // GPS target button
                        GestureDetector(
                          onTap: () {
                            _mapController.move(_mapCenter, 14.5);
                          },
                          child: Container(
                            width: 52,
                            height: 52,
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(14),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x1A000000),
                                  blurRadius: 12,
                                  offset: Offset(0, 4),
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.my_location_rounded,
                              color: AppColors.primary,
                              size: 22,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    // Category chips
                    SizedBox(
                      height: 40,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: _categories.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 10),
                        itemBuilder: (_, i) {
                          final cat = _categories[i];
                          final isSelected = _selectedCategory == cat.label;
                          return GestureDetector(
                            onTap: () => setState(() => _selectedCategory = cat.label),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                              decoration: BoxDecoration(
                                color: isSelected ? cat.color : AppColors.white,
                                borderRadius: BorderRadius.circular(AppDimens.radiusPill),
                                boxShadow: const [
                                  BoxShadow(
                                    color: Color(0x1A000000),
                                    blurRadius: 8,
                                    offset: Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    cat.icon,
                                    size: 16,
                                    color: isSelected ? AppColors.white : cat.color,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    cat.label,
                                    style: AppTextStyles.body.copyWith(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      color: isSelected
                                          ? AppColors.white
                                          : AppColors.textPrimary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // ── Filter button — bottom right ────────────────────────────────
          Positioned(
            right: 16,
            bottom: 160,
            child: GestureDetector(
              onTap: () {},
              child: Container(
                width: 52,
                height: 52,
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Color(0x445669FF),
                      blurRadius: 16,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.tune_rounded,
                  color: AppColors.white,
                  size: 24,
                ),
              ),
            ),
          ),

          // ── Bottom event peek card ──────────────────────────────────────
          Positioned(
            left: 16,
            right: 16,
            bottom: MediaQuery.of(context).padding.bottom + 16,
            child: GestureDetector(
              onTap: () => Navigator.pushNamed(
                context,
                AppRoutes.eventDetails,
                arguments: selectedEvent.id,
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(AppDimens.radiusCard),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x1A000000),
                      blurRadius: 20,
                      offset: Offset(0, 8),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(14),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Thumbnail
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: CachedNetworkImage(
                        imageUrl: selectedEvent.imageUrl,
                        width: 72,
                        height: 72,
                        fit: BoxFit.cover,
                        placeholder: (_, __) => Container(
                          width: 72,
                          height: 72,
                          color: AppColors.backgroundLight,
                        ),
                        errorWidget: (_, __, ___) => Container(
                          width: 72,
                          height: 72,
                          color: AppColors.backgroundLight,
                          child: const Icon(Icons.image_not_supported_outlined,
                              color: AppColors.iconGray),
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    // Info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  selectedEvent.date,
                                  style: AppTextStyles.labelDate.copyWith(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              // Bookmark
                              Icon(
                                selectedEvent.isFavourite
                                    ? Icons.bookmark_rounded
                                    : Icons.bookmark_border_rounded,
                                color: selectedEvent.isFavourite
                                    ? const Color(0xFFFF4C60)
                                    : AppColors.iconGray,
                                size: 20,
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          Text(
                            selectedEvent.title,
                            style: AppTextStyles.bodyLarge.copyWith(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              const Icon(
                                Icons.location_on_outlined,
                                size: 13,
                                color: AppColors.textSecondary,
                              ),
                              const SizedBox(width: 3),
                              Expanded(
                                child: Text(
                                  '${selectedEvent.venue} • ${selectedEvent.location}',
                                  style: AppTextStyles.bodySmall,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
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
          ),
        ],
      ),
    );
  }

  /// Tints OpenStreetMap tiles to the light grey style shown in Figma.
  Widget _greyMapTileBuilder(
    BuildContext context,
    Widget tileWidget,
    TileImage tile,
  ) {
    return ColorFiltered(
      colorFilter: const ColorFilter.matrix(<double>[
        0.33, 0.59, 0.11, 0, 30, // Red channel
        0.33, 0.59, 0.11, 0, 30, // Green channel
        0.33, 0.59, 0.11, 0, 30, // Blue channel
        0, 0, 0, 1, 0,           // Alpha channel
      ]),
      child: tileWidget,
    );
  }
}

// ── Data classes ─────────────────────────────────────────────────────────────

class _MarkerInfo {
  const _MarkerInfo({
    required this.latLng,
    required this.color,
    required this.icon,
    required this.eventIndex,
  });
  final LatLng latLng;
  final Color color;
  final IconData icon;
  final int eventIndex;
}

class _CategoryItem {
  const _CategoryItem({
    required this.label,
    required this.icon,
    required this.color,
  });
  final String label;
  final IconData icon;
  final Color color;
}

// ── Event Pin marker ─────────────────────────────────────────────────────────

/// Colored rounded-square pin with a triangle pointer at the bottom.
/// Matches the Figma map marker style exactly.
class _EventPin extends StatelessWidget {
  const _EventPin({
    required this.color,
    required this.icon,
    this.isSelected = false,
  });
  final Color color;
  final IconData icon;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Rounded square with icon
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: isSelected ? 52 : 44,
          height: isSelected ? 52 : 44,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(isSelected ? 16 : 12),
            boxShadow: [
              BoxShadow(
                color: color.withValues(alpha: 0.4),
                blurRadius: isSelected ? 12 : 6,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Icon(
            icon,
            color: AppColors.white,
            size: isSelected ? 26 : 22,
          ),
        ),
        // Triangle pointer
        CustomPaint(
          size: const Size(14, 8),
          painter: _TrianglePainter(color: color),
        ),
      ],
    );
  }
}

/// Paints a downward-pointing triangle for the pin pointer.
class _TrianglePainter extends CustomPainter {
  const _TrianglePainter({required this.color});
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final path = ui.Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width / 2, size.height)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_TrianglePainter old) => old.color != color;
}
