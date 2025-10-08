class Location {
  final int id;
  final String name;
  final double latitude;
  final double longitude;

  Location({
    required this.id,
    required this.name,
    required this.latitude,
    required this.longitude,
  });

  factory Location.fromMap(Map<String, dynamic> map) {
    return Location(
      id: map['id'],
      name: map['name'] ?? '',
      latitude: map['latitude']?.toDouble() ?? 0.0,
      longitude: map['longitude']?.toDouble() ?? 0.0,
    );
  }
  @override
bool operator ==(Object other) =>
    identical(this, other) ||
    other is Location &&
        runtimeType == other.runtimeType &&
        id == other.id;

@override
int get hashCode => id.hashCode;
}