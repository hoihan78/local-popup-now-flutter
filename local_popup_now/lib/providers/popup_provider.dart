import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

import '../models/popup.dart';
import '../services/api_service.dart';

class PopupProvider extends ChangeNotifier {
  final ApiService _apiService;

  PopupProvider({ApiService? apiService}) : _apiService = apiService ?? ApiService();

  List<Popup> _allPopups = [];
  bool _loading = false;
  String? _error;
  Position? _currentPosition;

  String _selectedCategory = '전체';
  double _maxDistanceKm = 30;
  DateTimeRange? _selectedPeriod;

  List<Popup> get allPopups => _allPopups;
  bool get loading => _loading;
  String? get error => _error;
  Position? get currentPosition => _currentPosition;
  String get selectedCategory => _selectedCategory;
  double get maxDistanceKm => _maxDistanceKm;
  DateTimeRange? get selectedPeriod => _selectedPeriod;

  List<String> get categories {
    final values = _allPopups.map((e) => e.category).toSet().toList()..sort();
    return ['전체', ...values];
  }

  List<Popup> get filteredPopups {
    return _allPopups.where((popup) {
      final categoryOk = _selectedCategory == '전체' || popup.category == _selectedCategory;

      bool distanceOk = true;
      if (_currentPosition != null) {
        final distanceMeter = Geolocator.distanceBetween(
          _currentPosition!.latitude,
          _currentPosition!.longitude,
          popup.latitude,
          popup.longitude,
        );
        distanceOk = distanceMeter <= _maxDistanceKm * 1000;
      }

      bool periodOk = true;
      if (_selectedPeriod != null) {
        final startsBeforeSelectedEnd = popup.startDate.isBefore(_selectedPeriod!.end) ||
            popup.startDate.isAtSameMomentAs(_selectedPeriod!.end);
        final endsAfterSelectedStart = popup.endDate.isAfter(_selectedPeriod!.start) ||
            popup.endDate.isAtSameMomentAs(_selectedPeriod!.start);
        periodOk = startsBeforeSelectedEnd && endsAfterSelectedStart;
      }

      return categoryOk && distanceOk && periodOk;
    }).toList();
  }

  Future<void> initialize() async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      await _getCurrentLocation();
      _allPopups = await _apiService.fetchPopups();
    } catch (e) {
      _error = '데이터를 불러오지 못했습니다: $e';
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> refreshNearby() async {
    if (_currentPosition == null) {
      await initialize();
      return;
    }

    _loading = true;
    notifyListeners();

    try {
      _allPopups = await _apiService.fetchNearbyPopups(
        latitude: _currentPosition!.latitude,
        longitude: _currentPosition!.longitude,
        radiusKm: _maxDistanceKm,
      );
      _error = null;
    } catch (e) {
      _error = '근처 팝업 데이터를 불러오지 못했습니다: $e';
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void setMaxDistanceKm(double value) {
    _maxDistanceKm = value;
    notifyListeners();
  }

  void setPeriod(DateTimeRange? range) {
    _selectedPeriod = range;
    notifyListeners();
  }

  Future<void> _getCurrentLocation() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return;

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied || permission == LocationPermission.deniedForever) {
      return;
    }

    _currentPosition = await Geolocator.getCurrentPosition();
  }

  double? distanceKmFor(Popup popup) {
    if (_currentPosition == null) return null;

    final meter = Geolocator.distanceBetween(
      _currentPosition!.latitude,
      _currentPosition!.longitude,
      popup.latitude,
      popup.longitude,
    );
    return meter / 1000;
  }
}
