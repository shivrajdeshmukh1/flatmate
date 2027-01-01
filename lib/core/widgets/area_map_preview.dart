import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../theme/app_colors.dart';

/// OpenStreetMap preview showing only an APPROXIMATE area circle (never exact address).
class AreaMapPreview extends StatelessWidget {
  const AreaMapPreview({
    super.key,
    required this.latitude,
    required this.longitude,
    required this.areaLabel,
    this.height = 190,
    this.interactive = false,
  });

  final double latitude;
  final double longitude;
  final String areaLabel;
  final double height;
  final bool interactive;

  @override
  Widget build(BuildContext context) {
    final center = LatLng(latitude, longitude);

    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: SizedBox(
        height: height,
        child: Stack(
          children: [
            FlutterMap(
              options: MapOptions(
                initialCenter: center,
                initialZoom: 13.6,
                interactionOptions: InteractionOptions(
                  flags: interactive
                      ? InteractiveFlag.all
                      : InteractiveFlag.none,
                ),
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.flatmate.app',
                  tileBuilder: _darkTileBuilder,
                ),
                CircleLayer(
                  circles: [
                    CircleMarker(
                      point: center,
                      radius: 650,
                      useRadiusInMeter: true,
                      color: AppColors.accent.withValues(alpha: 0.24),
                      borderColor: AppColors.accentLight,
                      borderStrokeWidth: 2,
                    ),
                  ],
                ),
              ],
            ),
            Positioned(
              left: 12,
              right: 12,
              bottom: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: AppColors.background.withValues(alpha: 0.88),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.surfaceBorder),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      size: 16,
                      color: AppColors.accentLight,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        'Approximate area: $areaLabel',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const Text(
                      'Exact address hidden',
                      style: TextStyle(
                        fontSize: 10.5,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Soft dark tint so bright OSM tiles blend nicely into our #0F1115 dark UI.
  static Widget _darkTileBuilder(
    BuildContext context,
    Widget tileWidget,
    TileImage tile,
  ) {
    return ColorFiltered(
      colorFilter: const ColorFilter.matrix(<double>[
        -0.78, 0, 0, 0, 215, // R
        0, -0.78, 0, 0, 218, // G
        0, 0, -0.72, 0, 228, // B
        0, 0, 0, 1, 0, // A
      ]),
      child: tileWidget,
    );
  }
}
