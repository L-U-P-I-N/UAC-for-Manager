enum VehicleStatus {
  active('نشطة (في الخدمة)', 'active'),
  notActive('غير نشطة (خارج الخدمة)', 'not_active');

  const VehicleStatus(this.displayName, this.name);

  final String displayName;
  final String name;

  String get colorCode {
    switch (this) {
      case VehicleStatus.active:
        return '#4CAF50'; // Green
      case VehicleStatus.notActive:
        return '#FF9800'; // Orange
    }
  }

  static VehicleStatus fromString(String value) {
    switch (value.toLowerCase()) {
      case 'active':
        return VehicleStatus.active;
      case 'not_active':
        return VehicleStatus.notActive;
      default:
        return VehicleStatus.active; // fallback
    }
  }

  String toJson() => name;

  static VehicleStatus fromJson(String json) => fromString(json);
}
