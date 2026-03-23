import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/popup.dart';

class ApiService {
  static const String _baseUrl = 'https://example.com/api';

  Future<List<Popup>> fetchPopups() async {
    try {
      final response = await http.get(Uri.parse('$_baseUrl/popups'));
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body) as List<dynamic>;
        return data.map((e) => Popup.fromJson(e as Map<String, dynamic>)).toList();
      }
    } catch (_) {}
    return _mockPopups;
  }

  Future<Popup?> fetchPopupById(String id) async {
    try {
      final response = await http.get(Uri.parse('$_baseUrl/popups/$id'));
      if (response.statusCode == 200) {
        return Popup.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
      }
    } catch (_) {}

    try {
      return _mockPopups.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }

  Future<List<Popup>> fetchNearbyPopups({
    required double latitude,
    required double longitude,
    double radiusKm = 5,
  }) async {
    try {
      final uri = Uri.parse(
        '$_baseUrl/popups/nearby?lat=$latitude&lng=$longitude&radiusKm=$radiusKm',
      );
      final response = await http.get(uri);
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body) as List<dynamic>;
        return data.map((e) => Popup.fromJson(e as Map<String, dynamic>)).toList();
      }
    } catch (_) {}

    return _mockPopups;
  }

  List<Popup> get _mockPopups => [
        Popup(
          id: '1',
          name: '성수 빈티지 팝업',
          description: '한정판 빈티지 의류와 소품을 만나보세요.',
          latitude: 37.5446,
          longitude: 127.0557,
          address: '서울 성동구 연무장길 12',
          startDate: DateTime.now().subtract(const Duration(days: 1)),
          endDate: DateTime.now().add(const Duration(days: 6)),
          category: '패션',
          images: ['https://picsum.photos/400/220?random=1'],
        ),
        Popup(
          id: '2',
          name: '홍대 디저트 팝업',
          description: 'SNS 인기 디저트를 한자리에서!',
          latitude: 37.5563,
          longitude: 126.9236,
          address: '서울 마포구 와우산로 29',
          startDate: DateTime.now(),
          endDate: DateTime.now().add(const Duration(days: 10)),
          category: '푸드',
          images: ['https://picsum.photos/400/220?random=2'],
        ),
        Popup(
          id: '3',
          name: '강남 테크 체험관',
          description: '최신 디바이스와 AI 서비스를 체험해보세요.',
          latitude: 37.4981,
          longitude: 127.0276,
          address: '서울 강남구 테헤란로 101',
          startDate: DateTime.now().add(const Duration(days: 2)),
          endDate: DateTime.now().add(const Duration(days: 14)),
          category: '테크',
          images: ['https://picsum.photos/400/220?random=3'],
        ),
      ];
}
