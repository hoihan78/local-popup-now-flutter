import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';

import '../models/popup.dart';
import '../providers/popup_provider.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<PopupProvider>(
      builder: (context, provider, _) {
        if (provider.loading) {
          return const Center(child: CircularProgressIndicator());
        }

        final markers = <Marker>{
          ...provider.filteredPopups.map(
            (popup) => Marker(
              markerId: MarkerId(popup.id),
              position: LatLng(popup.latitude, popup.longitude),
              infoWindow: InfoWindow(
                title: popup.name,
                snippet: popup.category,
                onTap: () => _showPopupDetail(context, popup, provider.distanceKmFor(popup)),
              ),
            ),
          ),
          if (provider.currentPosition != null)
            Marker(
              markerId: const MarkerId('me'),
              position: LatLng(provider.currentPosition!.latitude, provider.currentPosition!.longitude),
              icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
              infoWindow: const InfoWindow(title: '현재 위치'),
            ),
        };

        final initial = provider.currentPosition != null
            ? LatLng(provider.currentPosition!.latitude, provider.currentPosition!.longitude)
            : const LatLng(37.5665, 126.9780);

        return GoogleMap(
          initialCameraPosition: CameraPosition(target: initial, zoom: 13),
          myLocationEnabled: provider.currentPosition != null,
          myLocationButtonEnabled: true,
          markers: markers,
        );
      },
    );
  }

  void _showPopupDetail(BuildContext context, Popup popup, double? distanceKm) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(popup.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text('기간: ${_date(popup.startDate)} ~ ${_date(popup.endDate)}'),
              Text('카테고리: ${popup.category}'),
              Text('주소: ${popup.address}'),
              if (distanceKm != null) Text('거리: ${distanceKm.toStringAsFixed(1)}km'),
              const SizedBox(height: 8),
              Text(popup.description),
            ],
          ),
        );
      },
    );
  }

  String _date(DateTime d) =>
      '${d.year}.${d.month.toString().padLeft(2, '0')}.${d.day.toString().padLeft(2, '0')}';
}
