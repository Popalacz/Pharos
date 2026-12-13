import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:pharos/core/theme/app_colors.dart';

/// Web fallback for the Google map: a static grid of OpenStreetMap tiles (no API key, no extra package).
class OsmTileMap extends StatelessWidget {
  const OsmTileMap({super.key, required this.latitude, required this.longitude});

  final double latitude;
  final double longitude;

  static const int _zoom = 15;
  static const double _tileSize = 256;

  @override
  Widget build(BuildContext context) {
    final double tileCount = math.pow(2, _zoom).toDouble();
    final double latitudeRadians = latitude * math.pi / 180;
    final double tileX = (longitude + 180) / 360 * tileCount;
    final double tileY =
        (1 - math.log(math.tan(latitudeRadians) + 1 / math.cos(latitudeRadians)) / math.pi) / 2 * tileCount;

    return LayoutBuilder(
      builder: (context, constraints) {
        final double centerX = constraints.maxWidth / 2;
        final double centerY = constraints.maxHeight / 2;
        final int columnsEachSide = (centerX / _tileSize).ceil() + 1;
        final int rowsEachSide = (centerY / _tileSize).ceil() + 1;
        final List<Widget> tiles = [];

        for (int rowOffset = -rowsEachSide; rowOffset <= rowsEachSide; rowOffset++) {
          for (int columnOffset = -columnsEachSide; columnOffset <= columnsEachSide; columnOffset++) {
            final int column = tileX.floor() + columnOffset;
            final int row = tileY.floor() + rowOffset;
            tiles.add(
              Positioned(
                left: centerX + (column - tileX) * _tileSize,
                top: centerY + (row - tileY) * _tileSize,
                width: _tileSize,
                height: _tileSize,
                child: Image.network(
                  'https://tile.openstreetmap.org/$_zoom/$column/$row.png',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => ColoredBox(color: AppColors.fill),
                ),
              ),
            );
          }
        }

        return Stack(
          clipBehavior: Clip.hardEdge,
          children: [
            ...tiles,
            Positioned(
              left: centerX - 20,
              top: centerY - 40,
              child: Icon(Icons.location_on, size: 40, color: AppColors.error),
            ),
            Positioned(
              right: 6,
              bottom: 4,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                color: Colors.white70,
                child: const Text('© OpenStreetMap', style: TextStyle(fontSize: 10, color: Colors.black87)),
              ),
            ),
          ],
        );
      },
    );
  }
}
