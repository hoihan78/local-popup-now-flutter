import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/popup.dart';
import '../providers/popup_provider.dart';
import '../widgets/popup_card.dart';

class ListScreen extends StatelessWidget {
  const ListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<PopupProvider>(
      builder: (context, provider, _) {
        if (provider.loading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (provider.error != null) {
          return Center(child: Text(provider.error!));
        }

        final popups = provider.filteredPopups;

        return Column(
          children: [
            _FilterPanel(provider: provider),
            Expanded(
              child: popups.isEmpty
                  ? const Center(child: Text('조건에 맞는 팝업이 없습니다.'))
                  : ListView.builder(
                      itemCount: popups.length,
                      itemBuilder: (context, index) {
                        final Popup popup = popups[index];
                        return PopupCard(
                          popup: popup,
                          distanceKm: provider.distanceKmFor(popup),
                          onTap: () => _showPopupDetail(context, popup, provider.distanceKmFor(popup)),
                        );
                      },
                    ),
            ),
          ],
        );
      },
    );
  }

  void _showPopupDetail(BuildContext context, Popup popup, double? distanceKm) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(popup.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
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
}

class _FilterPanel extends StatelessWidget {
  final PopupProvider provider;

  const _FilterPanel({required this.provider});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('필터', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: provider.selectedCategory,
              decoration: const InputDecoration(labelText: '카테고리'),
              items: provider.categories
                  .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                  .toList(),
              onChanged: (v) {
                if (v != null) provider.setCategory(v);
              },
            ),
            const SizedBox(height: 8),
            Text('거리: ${provider.maxDistanceKm.toStringAsFixed(0)}km 이내'),
            Slider(
              value: provider.maxDistanceKm,
              min: 1,
              max: 50,
              divisions: 49,
              label: '${provider.maxDistanceKm.toStringAsFixed(0)}km',
              onChanged: provider.setMaxDistanceKm,
              onChangeEnd: (_) => provider.refreshNearby(),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              icon: const Icon(Icons.date_range),
              label: Text(
                provider.selectedPeriod == null
                    ? '기간 선택'
                    : '${_date(provider.selectedPeriod!.start)} ~ ${_date(provider.selectedPeriod!.end)}',
              ),
              onPressed: () async {
                final now = DateTime.now();
                final result = await showDateRangePicker(
                  context: context,
                  firstDate: DateTime(now.year - 1),
                  lastDate: DateTime(now.year + 1),
                  locale: const Locale('ko', 'KR'),
                );
                provider.setPeriod(result);
              },
            ),
          ],
        ),
      ),
    );
  }

  static String _date(DateTime d) =>
      '${d.year}.${d.month.toString().padLeft(2, '0')}.${d.day.toString().padLeft(2, '0')}';
}
