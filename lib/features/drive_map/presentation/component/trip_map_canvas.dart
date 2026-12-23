import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:isco_bus/core/responsive/inject_responsive_info.dart';
import 'package:isco_bus/features/drive_map/presentation/controller/cubit/trips_cubit.dart';

class TripMapCanvas extends StatefulWidget {
  const TripMapCanvas({
    super.key,
    required this.step,
    required this.onBack,
    this.onMapTap,
  });

  final TripStep step;
  final VoidCallback onBack;
  final VoidCallback? onMapTap;

  @override
  State<TripMapCanvas> createState() => _TripMapCanvasState();
}

class _TripMapCanvasState extends State<TripMapCanvas> {
  final MapController _mapController = MapController();

  
  static const LatLng _center = LatLng(30.5877, 31.5020);
  static const LatLng _userPos = LatLng(30.5870, 31.5000);
  static const LatLng _stationPos = LatLng(30.5885, 31.5035);
  static const LatLng _destinationPos = LatLng(30.5920, 31.5080);

  static const List<_BusPoint> _buses = [
    _BusPoint(1, LatLng(30.5900, 31.4975), Color(0xFFB00000)),
    _BusPoint(2, LatLng(30.5885, 31.5020), Colors.black),
    _BusPoint(3, LatLng(30.5845, 31.5050), Color(0xFFB8860B)),
    _BusPoint(4, LatLng(30.5915, 31.5070), Color(0xFFB8860B)),
  ];

  bool get _showAllBuses =>
      widget.step == TripStep.initialMap ||
      widget.step == TripStep.selectingBus ||
      widget.step == TripStep.confirmBus;

  bool get _showRoute =>
      widget.step == TripStep.busComing ||
      widget.step == TripStep.areYouIn ||
      widget.step == TripStep.onTrip ||
      widget.step == TripStep.areYouOff;

  bool get _toDestination =>
      widget.step == TripStep.onTrip || widget.step == TripStep.areYouOff;

  @override
  void didUpdateWidget(covariant TripMapCanvas oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.step != widget.step) {
    
      final target = _toDestination ? _destinationPos : _center;
      _mapController.move(target, _toDestination ? 15.5 : 16);
    }
  }

  @override
  Widget build(BuildContext context) {
    final double backSize = (0.055.w).clamp(20.0, 26.0);

    final routeEnd = _toDestination ? _destinationPos : _stationPos;
    final routeStart = _toDestination ? _stationPos : _userPos;

    return Stack(
      fit: StackFit.expand,
      children: [
        FlutterMap(
          mapController: _mapController,
          options: MapOptions(
            initialCenter: _center,
            initialZoom: 16,
            minZoom: 5,
            maxZoom: 19,
            onTap: (_, __) => widget.onMapTap?.call(),
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'com.example.isco_bus', 
            ),

          
            if (_showRoute)
              PolylineLayer(
                polylines: [
                  Polyline(
                    points: [
                      routeStart,
                      LatLng(routeStart.latitude, routeEnd.longitude),
                      routeEnd,
                    ],
                    strokeWidth: 4,
                    color: const Color(0xFFB00000),
                  ),
                ],
              ),

            MarkerLayer(
              markers: [
               
                if (_showAllBuses || widget.step == TripStep.busComing)
                  Marker(
                    point: _userPos,
                    width: 18,
                    height: 18,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 3),
                      ),
                    ),
                  ),

               
                if (_showAllBuses)
                  ..._buses.map(
                    (b) => Marker(
                      point: b.position,
                      width: 56,
                      height: 30,
                      child: _BusMarker(number: b.number, color: b.color),
                    ),
                  ),

               
                if (_showRoute)
                  Marker(
                    point: routeEnd,
                    width: 30,
                    height: 40,
                    alignment: Alignment.topCenter,
                    child: const Icon(
                      Icons.location_on,
                      color: Color(0xFFD50000),
                      size: 34,
                    ),
                  ),

               
                if (_showRoute)
                  Marker(
                    point: routeStart,
                    width: 56,
                    height: 30,
                    child: const _BusMarker(number: 2, color: Colors.black),
                  ),
              ],
            ),

            const RichAttributionWidget(
              alignment: AttributionAlignment.bottomLeft,
              attributions: [TextSourceAttribution('© OpenStreetMap contributors')],
            ),
          ],
        ),

        
        if (widget.step == TripStep.initialMap ||
            widget.step == TripStep.selectingBus)
          IgnorePointer(
            child: Align(
              alignment: const Alignment(0, 0.7),
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 0.06.w,
                  vertical: 0.006.h,
                ),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300.withValues(alpha: 0.9),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'Displayed All Busses',
                  style: TextStyle(
                    fontSize: (0.022.w).clamp(8.5, 10.5),
                    color: Colors.black54,
                  ),
                ),
              ),
            ),
          ),

      
        if (widget.step != TripStep.thankYou)
          SafeArea(
            bottom: false,
            child: Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: EdgeInsets.only(left: 0.035.w, top: 0.012.h),
                child: GestureDetector(
                  onTap: widget.onBack,
                  child: Container(
                    width: backSize,
                    height: backSize,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(color: Colors.black26, blurRadius: 4),
                      ],
                    ),
                    child: Icon(
                      Icons.chevron_left,
                      color: Colors.black87,
                      size: backSize * 0.8,
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _BusPoint {
  const _BusPoint(this.number, this.position, this.color);
  final int number;
  final LatLng position;
  final Color color;
}

class _BusMarker extends StatelessWidget {
  const _BusMarker({required this.number, required this.color});

  final int number;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: 44,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        Container(
          width: 18,
          height: 18,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.black, width: 2),
          ),
          child: Text(
            '$number',
            style: const TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w800,
              color: Colors.black,
            ),
          ),
        ),
      ],
    );
  }
}