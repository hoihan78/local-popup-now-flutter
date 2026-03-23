class Popup {
  final String id;
  final String name;
  final String description;
  final double latitude;
  final double longitude;
  final String address;
  final DateTime startDate;
  final DateTime endDate;
  final String category;
  final List<String> images;

  const Popup({
    required this.id,
    required this.name,
    required this.description,
    required this.latitude,
    required this.longitude,
    required this.address,
    required this.startDate,
    required this.endDate,
    required this.category,
    required this.images,
  });

  factory Popup.fromJson(Map<String, dynamic> json) {
    return Popup(
      id: (json['id'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      description: (json['description'] ?? '').toString(),
      latitude: (json['location']?['latitude'] ?? json['latitude'] ?? 0).toDouble(),
      longitude: (json['location']?['longitude'] ?? json['longitude'] ?? 0).toDouble(),
      address: (json['address'] ?? '').toString(),
      startDate: DateTime.parse(json['startDate'].toString()),
      endDate: DateTime.parse(json['endDate'].toString()),
      category: (json['category'] ?? '기타').toString(),
      images: (json['images'] as List<dynamic>? ?? const []).map((e) => e.toString()).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'location': {
        'latitude': latitude,
        'longitude': longitude,
      },
      'address': address,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate.toIso8601String(),
      'category': category,
      'images': images,
    };
  }
}
