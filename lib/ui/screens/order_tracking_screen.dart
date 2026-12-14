import 'package:pharos/core/utils/app_logger.dart';
import 'package:flutter/material.dart';
import 'package:pharos/core/theme/order_status_color.dart';
import 'package:pharos/core/theme/app_spacing.dart';
import 'package:flutter/services.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:pharos/core/network/api_service.dart';
import 'package:pharos/data/models/order_model.dart';
import 'package:provider/provider.dart';
import 'package:pharos/core/providers/localization_provider.dart';
import 'package:pharos/core/theme/app_colors.dart';
import 'package:pharos/core/constants/pharos_layout.dart';
import 'package:pharos/core/providers/orders_provider.dart';
import 'package:pharos/data/repositories/order_repository.dart';
import 'package:pharos/ui/screens/review_form_screen.dart';
import 'dart:async';
import 'package:intl/intl.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:pharos/ui/widgets/osm_tile_map.dart';
import 'package:pharos/l10n/app_localizations.dart';

class OrderTrackingScreen extends StatefulWidget {
  final OrderModel order;

  const OrderTrackingScreen({super.key, required this.order});

  @override
  State<OrderTrackingScreen> createState() => _OrderTrackingScreenState();
}

class _OrderTrackingScreenState extends State<OrderTrackingScreen> {
  static const String _orderDatePattern = 'dd.MM.yyyy';
  static const int _deliveredStepIndex = 3;

  late OrderModel _currentOrder;
  bool _isRefreshing = false;
  late final IOrderRepository _orderRepository;

  Completer<GoogleMapController> _mapController = Completer();
  
  // Mock coordinates for demo (Warsaw Center to User Address)
  static const LatLng _warehouseLoc = LatLng(52.2297, 21.0122);
  static const LatLng _userLoc = LatLng(52.2356, 21.0101);
  static const LatLng _courierLoc = LatLng(52.2320, 21.0110);

  Set<Marker> _markers = {};
  Set<Polyline> _polylines = {};

  @override
  void initState() {
    super.initState();
    _currentOrder = widget.order;
    _orderRepository = OrderRepository(apiService: context.read<ApiService>());
    _initMapData();
    WidgetsBinding.instance.addPostFrameCallback((_) => _refreshOrder());
  }

  void _initMapData() {
    _markers = {
      Marker(
        markerId: const MarkerId('warehouse'),
        position: _warehouseLoc,
        infoWindow: InfoWindow(title: AppLocalizations.of(context)!.warehouseMarker),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueOrange),
      ),
      Marker(
        markerId: const MarkerId('user'),
        position: _userLoc,
        infoWindow: InfoWindow(title: AppLocalizations.of(context)!.yourAddressMarker),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
      ),
      if (_currentOrder.status == 'Wysłano' || _currentOrder.status == 'W drodze')
        Marker(
          markerId: const MarkerId('courier'),
          position: _courierLoc,
          infoWindow: InfoWindow(title: AppLocalizations.of(context)!.courierMarker),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
        ),
    };

    _polylines = {
      Polyline(
        polylineId: const PolylineId('route'),
        points: [_warehouseLoc, _courierLoc, _userLoc],
        color: AppColors.accent,
        width: 4,
        patterns: [PatternItem.dash(20), PatternItem.gap(10)],
      ),
    };
  }

  Future<void> _refreshOrder() async {
    setState(() => _isRefreshing = true);
    final result = await _orderRepository.getOrderDetails(_currentOrder.id);
    
    result.fold(
      (failure) => AppLog.e('Refresh Order Error: $failure'),
      (updatedOrder) {
        if (mounted) {
          setState(() {
            _currentOrder = updatedOrder;
            _initMapData();
          });
          context.read<OrdersProvider>().fetchOrders();
        }
      },
    );

    setState(() => _isRefreshing = false);
  }

  @override
  Widget build(BuildContext context) {
    final loc = context.watch<LocalizationProvider>();
    
    final List<Map<String, dynamic>> steps = [
      {
        'title': AppLocalizations.of(context)!.trackingPlacedTitle,
        'desc': AppLocalizations.of(context)!.trackingPlacedDesc,
        'icon': Icons.assignment_turned_in_outlined,
        'state': _getStepState(0, _currentOrder.status),
      },
      {
        'title': AppLocalizations.of(context)!.trackingPreparingTitle,
        'desc': AppLocalizations.of(context)!.trackingPreparingDesc,
        'icon': Icons.inventory_2_outlined,
        'state': _getStepState(1, _currentOrder.status),
      },
      {
        'title': AppLocalizations.of(context)!.trackingShippedTitle,
        'desc': AppLocalizations.of(context)!.trackingShippedDesc,
        'icon': Icons.local_shipping_outlined,
        'state': _getStepState(2, _currentOrder.status),
      },
      {
        'title': AppLocalizations.of(context)!.trackingDeliveredTitle,
        'desc': AppLocalizations.of(context)!.trackingDeliveredDesc,
        'icon': Icons.verified_outlined,
        'state': _getStepState(3, _currentOrder.status),
      },
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.orderStatusTitle, style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 2, fontSize: 16)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            tooltip: AppLocalizations.of(context)!.a11yRefresh,
            icon: _isRefreshing 
                ? SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.accentText))
                : Icon(Icons.refresh_rounded, color: AppColors.text),
            onPressed: _isRefreshing ? null : _refreshOrder,
          )
        ],
      ),
      body: Stack(
        children: [
          Column(
            children: [
              _buildMapHeader(),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: _refreshOrder,
                  color: AppColors.accentText,
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(PharosLayout.spaceLg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildOrderBrief(loc),
                        const SizedBox(height: AppSpacing.s32),
                        _buildTimelineHeader(),
                        const SizedBox(height: AppSpacing.s24),
                        ...List.generate(steps.length, (index) {
                          final step = steps[index];
                          return _OrderTimelineTile(
                            title: step['title'],
                            description: step['desc'],
                            icon: step['icon'],
                            state: step['state'],
                            isFirst: index == 0,
                            isLast: index == steps.length - 1,
                          );
                        }),
                        const SizedBox(height: AppSpacing.s32),
                        if (_isDelivered) ...[
                          _buildReviewButton(),
                          const SizedBox(height: AppSpacing.s16),
                        ],
                        _buildSupportSection(),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMapHeader() {
    return Container(
      height: 240,
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.text.withOpacity(0.05)),
        boxShadow: [BoxShadow(color: AppColors.shadow.withOpacity(AppColors.shadowOpacity), blurRadius: 15, offset: const Offset(0, 8))],
      ),
      // The Google Maps web SDK needs an API key script; without it the map fails with "Unexpected error".
      child: kIsWeb
          ? OsmTileMap(latitude: _courierLoc.latitude, longitude: _courierLoc.longitude)
          : GoogleMap(
              initialCameraPosition: const CameraPosition(target: _courierLoc, zoom: 14),
              markers: _markers,
              polylines: _polylines,
              myLocationButtonEnabled: false,
              zoomControlsEnabled: false,
              onMapCreated: (GoogleMapController controller) {
                _mapController.complete(controller);
                if (AppColors.isDark) {
                  controller.setMapStyle(_mapDarkStyle);
                }
              },
            ),
    );
  }

  bool get _isDelivered => _currentOrder.status == 'Dostarczono' || _currentOrder.status == 'Dostarczone';

  String _formatOrderDate(String rawDate) {
    final DateTime? parsedDate = DateTime.tryParse(rawDate);
    if (parsedDate == null) {
      return rawDate.split(' ')[0];
    }

    return DateFormat(_orderDatePattern).format(parsedDate);
  }

  Widget _buildTimelineHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          AppLocalizations.of(context)!.fulfillmentHistory,
          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w900, letterSpacing: 1.5, color: AppColors.textSecondary),
        ),
      ],
    );
  }

  Widget _buildOrderBrief(LocalizationProvider loc) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.text.withOpacity(0.05)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(AppLocalizations.of(context)!.referenceLabel, style: TextStyle(color: AppColors.textSecondary, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1)),
                  const SizedBox(height: AppSpacing.s4),
                  Text(_currentOrder.reference, style: TextStyle(color: AppColors.text, fontWeight: FontWeight.w900, fontSize: 18)),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: OrderStatusColor.of(_currentOrder.status).withOpacity(0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  _currentOrder.status.toUpperCase(),
                  style: TextStyle(color: OrderStatusColor.of(_currentOrder.status), fontSize: 12, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          Padding(padding: EdgeInsets.symmetric(vertical: 20), child: Divider(color: AppColors.divider, height: 1)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _briefItem('DATA', _formatOrderDate(_currentOrder.date)),
              _briefItem('KWOTA', loc.formatPrice(_currentOrder.totalPaid)),
              _briefItem('STATUS', AppLocalizations.of(context)!.paidBadge),
            ],
          ),
        ],
      ),
    );
  }

  Widget _briefItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(color: AppColors.textSecondary, fontSize: 12, fontWeight: FontWeight.bold)),
        const SizedBox(height: AppSpacing.s4),
        Text(value, style: TextStyle(color: AppColors.text, fontWeight: FontWeight.bold, fontSize: 12)),
      ],
    );
  }

  Widget _buildReviewButton() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 24),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.success.withOpacity(0.05),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.success.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Icon(Icons.star_rounded, color: AppColors.success, size: 40),
          const SizedBox(height: AppSpacing.s12),
          Text(AppLocalizations.of(context)!.rateProductsQuestion, style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1, fontSize: 14)),
          const SizedBox(height: AppSpacing.s8),
          Text(
            AppLocalizations.of(context)!.trackingFeedbackHint,
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => ReviewFormScreen(orderId: _currentOrder.id, title: AppLocalizations.of(context)!.reviewTitle)));
              },
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.successFill, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
              child: Text(AppLocalizations.of(context)!.addReviewButton, style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildSupportSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.accent.withOpacity(0.05),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.accent.withOpacity(0.1)),
      ),
      child: Column(
        children: [
          Icon(Icons.support_agent_rounded, color: AppColors.accentText, size: 32),
          const SizedBox(height: AppSpacing.s12),
          Text(AppLocalizations.of(context)!.technicalHelp, style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1, fontSize: 14)),
          const SizedBox(height: AppSpacing.s16),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.accentText,
                side: BorderSide(color: AppColors.accent),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: Text(AppLocalizations.of(context)!.askQuestionButton, style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          )
        ],
      ),
    );
  }

  _TimelineState _getStepState(int stepIdx, String currentStatus) {
    final statusMap = {
      'Oczekiwanie': 0,
      'W przygotowaniu': 1,
      'Wysłano': 2,
      'W drodze': 2,
      'Dostarczono': 3,
      'Dostarczone': 3,
    };
    final currentIdx = statusMap[currentStatus] ?? 0;
    if (currentIdx == _deliveredStepIndex) return _TimelineState.completed;
    if (stepIdx < currentIdx) return _TimelineState.completed;
    if (stepIdx == currentIdx) return _TimelineState.active;
    return _TimelineState.pending;
  }

  static const String _mapDarkStyle = '''
  [
    {"elementType": "geometry", "stylers": [{"color": "#212121"}]},
    {"elementType": "labels.icon", "stylers": [{"visibility": "off"}]},
    {"elementType": "labels.text.fill", "stylers": [{"color": "#757575"}]},
    {"elementType": "labels.text.stroke", "stylers": [{"color": "#212121"}]},
    {"featureType": "administrative", "elementType": "geometry", "stylers": [{"color": "#757575"}]},
    {"featureType": "poi", "elementType": "labels.text.fill", "stylers": [{"color": "#757575"}]},
    {"featureType": "road", "elementType": "geometry.fill", "stylers": [{"color": "#2c2c2c"}]},
    {"featureType": "water", "elementType": "geometry", "stylers": [{"color": "#000000"}]}
  ]
  ''';
}

enum _TimelineState { completed, active, pending }

class _OrderTimelineTile extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final _TimelineState state;
  final bool isFirst;
  final bool isLast;

  const _OrderTimelineTile({required this.title, required this.description, required this.icon, required this.state, required this.isFirst, required this.isLast});

  @override
  Widget build(BuildContext context) {
    final color = state == _TimelineState.completed ? AppColors.success : (state == _TimelineState.active ? AppColors.inProgress : AppColors.textDisabled);
    return IntrinsicHeight(
      child: Row(
        children: [
          Column(
            children: [
              Container(
                width: 40, height: 40,
                decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle, border: Border.all(color: color, width: state == _TimelineState.active ? 2 : 1)),
                child: Icon(state == _TimelineState.completed ? Icons.check : icon, color: color, size: 18),
              ),
              if (!isLast) Expanded(child: Container(width: 1, color: color.withOpacity(0.2))),
            ],
          ),
          const SizedBox(width: AppSpacing.s16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: AppSpacing.s4),
                Text(title, style: TextStyle(fontWeight: FontWeight.w900, fontSize: 13, color: state == _TimelineState.pending ? AppColors.textSecondary : AppColors.text)),
                const SizedBox(height: AppSpacing.s4),
                Text(description, style: TextStyle(fontSize: 12, color: state == _TimelineState.pending ? AppColors.textMuted : AppColors.textSecondary)),
                const SizedBox(height: AppSpacing.s24),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
